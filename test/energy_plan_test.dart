import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart' show BodyweightEntry, LoggedSession;
import 'package:gymmane/screens/nutrition_screen.dart' show showGoalsSheet;
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

const none = PlanSafety({});

EnergyInput person({
  String sex = 'male',
  int age = 30,
  double cm = 180,
  double kg = 80,
  PlanGoal goal = PlanGoal.lose,
  double? fat,
  DayMove move = DayMove.sitting,
  int sessions = 3,
  double? target,
  LiftYears years = LiftYears.fresh,
  PlanSafety safety = none,
}) =>
    EnergyInput(
      sex: sex,
      age: age,
      heightCm: cm,
      weightKg: kg,
      goal: goal,
      bodyFat: fat,
      move: move,
      sessions: sessions,
      targetKg: target,
      years: years,
      safety: safety,
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.bodyKnown = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
    fit.setUseKj(false);
    fit.profile
      ..sex = 'male'
      ..age = 30
      ..heightCm = 180
      ..weightKg = 80;
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
  });

  group('values worked by hand', () {
    test('energy at rest', () {
      expect(person().resting, 1780);
      expect(person(sex: 'female', age: 25, cm: 165, kg: 60).resting, 1345.25);
      expect(person(fat: 20).resting, closeTo(1752.4, 0.001));
    });

    test('training is spread over the week once', () {
      final p = person();
      expect(p.kcalPerSession, closeTo(266.67, 0.01));
      expect(p.trainingPerDay, closeTo(114.29, 0.01));
      expect(p.maintenance, closeTo(2428.29, 0.01));
      expect(person(sessions: 0).maintenance, closeTo(2314, 0.01));
    });

    test('three ways to lose, half a percent a week in the middle', () {
      final p = person();
      expect([for (final o in p.options) o.kcal], [2210, 1990, 1830]);
      final steady = p.options[1];
      expect(p.recommended, PlanPace.steady);
      expect(steady.weeklyPct, closeTo(-0.5, 0.01));
      expect(steady.macros.protein, 145);
      expect(steady.macros.fat, 64);
      expect(steady.macros.carbs, 209);
      expect(steady.macros.fiber, 28);
      expect(p.waterMl, 2750);
    });

    test('a higher weight counts protein on an adjusted weight', () {
      final p = person(kg: 130);
      expect(p.proteinWeight, closeTo(81 + 0.25 * 49, 0.001));
      expect(p.options.first.macros.protein, 170);
    });

    test('lowest target is a body mass index of 18.5, rounded up', () {
      expect(EnergyInput.lowestTarget(180), 60);
      expect(EnergyInput.lowestTarget(165), 50.5);
    });
  });

  group('safety', () {
    test('never a cut for the four groups or without an answer', () {
      final cases = [
        person(age: 17),
        person(age: 12, cm: 150, kg: 45),
        person(sex: 'female', safety: const PlanSafety({HealthFact.pregnant})),
        person(safety: const PlanSafety({HealthFact.eating})),
        person(kg: 58),
        person(safety: const PlanSafety.unsaid()),
      ];
      for (final base in cases) {
        for (final goal in PlanGoal.values) {
          final p = EnergyInput(
              sex: base.sex,
              age: base.age,
              heightCm: base.heightCm,
              weightKg: base.weightKg,
              goal: goal,
              sessions: 3,
              targetKg: 50,
              safety: base.safety);
          expect(p.mayCut, isFalse);
          for (final o in p.options) {
            expect(o.kcal, greaterThanOrEqualTo(p.maintenance.floor()), reason: '$goal');
            expect(o.weeklyKg, greaterThanOrEqualTo(0));
          }
          expect(p.kcalRange.$1, greaterThanOrEqualTo(p.maintenance.floor()));
          if (goal == PlanGoal.lose) expect(p.safeTarget, isNull);
        }
      }
    });

    test('minors, pregnancy and an eating disorder get habits and a kind note', () {
      expect(person(age: 17).habitsOnly, isTrue);
      expect(person(age: 17).options, isEmpty);
      expect(person(age: 17).notes, contains(PlanNote.minor));
      expect(person(safety: const PlanSafety({HealthFact.pregnant})).notes, [PlanNote.pregnant]);
      expect(person(safety: const PlanSafety({HealthFact.eating})).notes, [PlanNote.eating]);
      expect(person(age: 18).habitsOnly, isFalse);
    });

    test('a low weight can hold or gain', () {
      final p = person(kg: 58, goal: PlanGoal.gain);
      expect(p.notes, contains(PlanNote.underweight));
      expect(p.options.length, 3);
      expect(p.options.first.kcal, greaterThan(p.maintenance));
    });

    test('a condition keeps it gentle and asks for a doctor', () {
      for (final (fact, note) in [
        (HealthFact.diabetes, PlanNote.diabetes),
        (HealthFact.kidney, PlanNote.kidney),
        (HealthFact.heart, PlanNote.heart),
      ]) {
        final p = person(safety: PlanSafety({fact}));
        expect([for (final o in p.options) o.pace], [PlanPace.gentle]);
        expect(p.notes, contains(note));
      }
      final kidney = person(safety: const PlanSafety({HealthFact.kidney}));
      expect(kidney.options.first.macros.protein, lessThanOrEqualTo(64));
      expect(kidney.macrosFor(2200, protein: 200).protein, lessThanOrEqualTo(64));
      expect(kidney.waterMl, isNull);
      expect(person(safety: const PlanSafety({HealthFact.heart})).waterMl, isNull);
    });

    test('a target below the healthy range is never used', () {
      final p = person(target: 45);
      expect(p.safeTarget, 60);
      expect(p.notes, contains(PlanNote.targetRaised));
      final close = person(kg: 60.2, target: 50);
      expect(close.safeGoal, PlanGoal.healthy);
      expect(close.notes, contains(PlanNote.lowRoom));
    });

    test('extreme people stay inside every limit', () {
      for (final sex in ['male', 'female']) {
        for (final age in [18, 40, 64, 65, 90]) {
          for (final cm in [120.0, 150.0, 175.0, 250.0]) {
            for (final kg in [30.0, 45.0, 70.0, 120.0, 250.0]) {
              for (final goal in PlanGoal.values) {
                for (final n in [0, 14]) {
                  final p = person(sex: sex, age: age, cm: cm, kg: kg, goal: goal, sessions: n, target: 60);
                  final options = p.options;
                  expect(options, isNotEmpty);
                  expect([for (final o in options) o.pace], contains(p.recommended));
                  p.notes;
                  for (final o in options) {
                    expect(o.kcal, greaterThanOrEqualTo(sex == 'male' ? 1500 : 1200));
                    expect(o.kcal, greaterThanOrEqualTo(p.resting * 0.9 - 1));
                    expect(o.weeklyPct, greaterThanOrEqualTo(-1.02));
                    if (p.maintenance > p.floor && (goal == PlanGoal.gain || goal == PlanGoal.muscle)) {
                      expect(o.weeklyPct, lessThan(0.6));
                    }
                    final m = o.macros;
                    expect(m.carbs, greaterThan(0));
                    expect(m.fat * 9, greaterThanOrEqualTo(o.kcal * 0.2 - 1));
                    expect((m.protein * 4 + m.carbs * 4 + m.fat * 9 - o.kcal).abs(), lessThan(6));
                    if (o.weeks case final w?) {
                      expect(w.$1, inInclusiveRange(1, EnergyInput.maxWeeks));
                      expect(w.$2, greaterThanOrEqualTo(w.$1));
                    }
                  }
                }
              }
            }
          }
        }
      }
    });
  });

  test('a faster pace never means more food when losing, or less when gaining', () {
    for (final kg in [55.0, 63.0, 80.0, 110.0, 160.0]) {
      for (final n in [0, 3, 7]) {
        final down = [for (final o in person(kg: kg, sessions: n).options) o.kcal];
        final up = [for (final o in person(kg: kg, sessions: n, goal: PlanGoal.muscle).options) o.kcal];
        for (var i = 1; i < down.length; i++) {
          expect(down[i], lessThan(down[i - 1]));
        }
        for (var i = 1; i < up.length; i++) {
          expect(up[i], greaterThan(up[i - 1]));
        }
      }
    }
  });

  test('muscle gain slows with experience', () {
    double steady(LiftYears y) => person(goal: PlanGoal.muscle, years: y).options[1].weeklyPct;
    expect(steady(LiftYears.fresh), greaterThan(steady(LiftYears.some)));
    expect(steady(LiftYears.some), greaterThan(steady(LiftYears.long)));
  });

  test('weeks to the goal are a range that allows for slowing down', () {
    final o = person(target: 74).options[1];
    final straight = 6 / -o.weeklyKg;
    expect(o.weeks!.$1, greaterThan(straight));
    expect(o.weeks!.$2, greaterThan(o.weeks!.$1));
    expect(o.weeks!.$2, lessThan(52));
    expect(person().options[1].weeks, isNull);
  });

  group('the app follows the plan', () {
    void lose({PlanSafety safety = none, double? target = 74}) {
      final p = fit.planInput(goal: PlanGoal.lose, sessions: 3, targetKg: target, safety: safety);
      fit.useEnergyPlan(p, option: p.options.where((o) => o.pace == p.recommended).first);
    }

    test('goals, aim, target and activity are set', () {
      fit.setAddBurned(true);
      fit.splitRestGoals(true);
      lose();
      expect(fit.activeGoals.kcal, 1990);
      expect(fit.activeGoals.protein, 145);
      expect(fit.activeGoals.waterMl, 2750);
      expect(fit.kcalBudgetOn(todayDate()), 1990);
      expect(fit.addBurned, isFalse);
      expect(fit.restGoals, isNull);
      expect(fit.weightGoalKg, 74);
      expect(fit.weightAim, 'lose');
      expect(fit.effectiveWeightAim, 'lose');
      expect(fit.profile.activity, 1.375);
      expect(fit.latestBodyweight!.kg, 80);
      final (low, high) = fit.paceBand!;
      expect(low, lessThan(-0.5));
      expect(high, inExclusiveRange(-0.5, 0));
      fit.setNutritionGoals(fit.activeGoals.copyWith(kcal: 2300));
      expect(fit.planEdited, isTrue);
      fit.useSuggestedGoals();
      expect(fit.activeGoals.kcal, 1990);
    });

    test('kidney or heart disease leaves the water goal alone', () {
      fit.setNutritionGoals(const NutritionGoals(waterMl: 1200));
      lose(safety: const PlanSafety({HealthFact.kidney}));
      expect(fit.activeGoals.waterMl, 1200);
    });

    test('a habits plan never leaves a cut behind', () {
      fit.setNutritionGoals(const NutritionGoals(kcal: 1300));
      fit.setWeightGoal(60);
      fit.useEnergyPlan(fit.planInput(goal: PlanGoal.lose, safety: const PlanSafety({HealthFact.eating})),
          hideNumbers: true);
      expect(fit.energyPlan!.habits, isTrue);
      expect(fit.activeGoals.kcal, greaterThanOrEqualTo(fit.planInput().maintenance.floor()));
      expect(fit.weightGoalKg, 0);
      expect(fit.trackerOn(Tracker.calories), isFalse);
      expect(fit.trackerOn(Tracker.weight), isFalse);
      expect(fit.planReview!.proposes, isFalse);
    });

    test('the quick suggestion is safe too, with no plan at all', () {
      fit.setWeightGoal(60);
      final cut = fit.suggestedGoals.kcal;
      fit.profile.age = 16;
      expect(fit.mayCutCalories, isFalse);
      fit.setWeightGoal(0);
      final hold = fit.suggestedGoals.kcal;
      fit.setWeightGoal(60);
      expect(fit.suggestedGoals.kcal, hold);
      expect(cut, lessThan(hold));
      fit.profile.age = 30;
      fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
      expect(fit.mayCutCalories, isFalse);
    });

    test('saved, restored and reset, with health answers kept out of backups', () {
      lose(safety: const PlanSafety({HealthFact.diabetes}));
      final text = Store.instance.exportJson(fit.toJson());
      expect(text.contains('diabetes'), isFalse);
      expect(Store.instance.note('planSafety'), contains('diabetes'));
      final kcal = fit.energyPlan!.kcal;
      final saved = fit.toJson();
      fit.persistNow();
      fit.energyPlan = null;
      fit.loadFromStore();
      expect(fit.energyPlan!.kcal, kcal);
      fit.resetAllData();
      expect(fit.energyPlan, isNull);
      expect(fit.planSafety, isNull);
      expect(Store.instance.note('planSafety'), '');
      expect(fit.tryApplyBackup(saved), isNotNull);
      expect(fit.energyPlan!.goal, PlanGoal.lose);
      expect(fit.energyPlan!.targetKg, 74);
      expect(fit.planSafety, isNull);
    });

    test('old or broken data loads', () {
      fit.loadEnergyPlan(null);
      expect(fit.energyPlan, isNull);
      for (final bad in [1, 'x', [], {}, {'plan': 3}, {'plan': {'goal': 'lose'}}]) {
        fit.loadEnergyPlan(bad);
        expect(fit.energyPlan, isNull);
      }
      expect(PlanSafety.fromJson({'said': true, 'facts': ['new-thing']})!.said, isFalse);
      expect(PlanSafety.fromJson('x'), isNull);
    });

    test('health answers can be deleted', () {
      lose();
      fit.forgetPlanSafety();
      expect(fit.planSafety, isNull);
      expect(fit.planInput().mayCut, isFalse);
      final review = fit.planReview!;
      expect(review.kind, PlanCheck.tooLow);
      expect(fit.activeGoals.kcal, 1990);
      fit.acceptPlanReview();
      expect(fit.activeGoals.kcal, review.kcal);
      expect(fit.weightAim, 'hold');
      expect(fit.planReview!.proposes, isFalse);
    });

    test('training comes from the log when there is one', () {
      expect(fit.usualTraining, fit.profile.weeklyGoal);
      for (var i = 1; i <= 27; i += 3) {
        fit.sessions.add(LoggedSession(shiftDays(DateTime.now(), -i), 3600, const []));
      }
      fit.persistNow();
      expect(fit.trainingFromLog, isTrue);
      expect(fit.usualTraining, 3);
      expect(fit.usualSessionKcal, closeTo(320, 1));
    });
  });

  group('checking against real weight', () {
    void since(int days, double perWeek, {double? target = 70, int? eaten, PlanPace pace = PlanPace.steady}) {
      fit.bodyweight.clear();
      fit.profile.weightKg = 80;
      final p = fit.planInput(goal: PlanGoal.lose, sessions: 3, targetKg: target, safety: none);
      fit.useEnergyPlan(p, option: p.options.where((o) => o.pace == pace).first);
      final from = DateTime.now().subtract(Duration(days: days));
      fit.energyPlan = FoodPlan.fromJson({
        ...fit.energyPlan!.toJson(),
        'from': from.toIso8601String(),
        'changed': from.toIso8601String(),
      });
      fit.bodyweight
        ..clear()
        ..addAll([
          for (var d = 0; d <= days; d += 3)
            BodyweightEntry(from.add(Duration(days: d, hours: 1)), 80 + perWeek * d / 7),
        ]);
      if (eaten == null) return;
      for (var d = 1; d <= 10; d++) {
        fit.setNutritionDay(shiftDays(todayDate(), -d));
        if (fit.nutritionDay != shiftDays(todayDate(), -d)) continue;
        fit.logQuick('Food', Macros(kcal: eaten.toDouble()));
      }
      fit.setNutritionDay(todayDate());
    }

    test('waits two weeks', () {
      since(12, 0);
      expect(fit.planReview!.kind, PlanCheck.early);
      expect(fit.planReview!.daysLeft, 2);
    });

    test('needs weigh-ins', () {
      since(20, 0);
      fit.bodyweight.removeRange(2, fit.bodyweight.length);
      expect(fit.planReview!.kind, PlanCheck.needWeights);
    });

    test('says nothing when it goes as planned', () {
      since(20, -0.4);
      expect(fit.planReview!.kind, PlanCheck.onTrack);
    });

    test('a slow start suggests a little less, and only when accepted', () {
      since(20, -0.25);
      final r = fit.planReview!;
      expect(r.kind, PlanCheck.less);
      expect(r.kcal, 1890);
      expect(fit.activeGoals.kcal, 1990);
      fit.declinePlanReview();
      expect(fit.activeGoals.kcal, 1990);
      expect(fit.planReview!.kind, PlanCheck.early);
      since(20, 0);
      expect(fit.planReview!.kcal, 1840);
      final protein = fit.activeGoals.protein;
      fit.acceptPlanReview();
      expect(fit.activeGoals.kcal, 1840);
      expect(fit.activeGoals.protein, protein);
      expect(fit.planEdited, isFalse);
      expect(fit.planReview!.kind, PlanCheck.early);
      expect(fit.planReview!.expected, closeTo(-0.4, 0.01));
    });

    test('too fast suggests more food', () {
      since(20, -1);
      expect(fit.planReview!.kind, PlanCheck.more);
      expect(fit.planReview!.kcal, 2140);
    });

    test('never goes under the limit', () {
      since(20, 0, pace: PlanPace.faster);
      expect(fit.planReview!.kind, PlanCheck.atFloor);
      expect(fit.planReview!.proposes, isFalse);
    });

    test('eating above the target is not a reason to lower it', () {
      since(20, 0, eaten: 2400);
      final r = fit.planReview!;
      expect(r.kind, PlanCheck.logGap);
      expect(r.logged, 2400);
      expect(r.proposes, isFalse);
    });

    test('the target weight ends the plan kindly', () {
      since(20, -0.4, target: 79.5);
      expect(fit.planReview!.kind, PlanCheck.reached);
    });
  });

  test('food ideas exist in the library and respect the eating style', () {
    for (final style in EatStyle.values) {
      final foods = planFoodNames(style);
      expect(foods.length, inInclusiveRange(4, 8), reason: '$style');
    }
    for (final (slug, _, styles) in kProteinIdeas) {
      final food = FoodLibrary.byId('a:$slug');
      expect(food, isNotNull, reason: slug);
      if (styles.contains(EatStyle.vegan)) expect(food!.per100.animal, 0, reason: slug);
      if (styles.contains(EatStyle.vegetarian) || styles.contains(EatStyle.jain)) {
        expect(food!.cat, isNot(anyOf(FoodCat.meat, FoodCat.fish, FoodCat.egg)), reason: slug);
        expect(slug.contains('egg'), isFalse);
      }
    }
  });

  group('screens', () {
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(tester.takeException(), isNull);
    }

    Future<void> press(WidgetTester tester, String text) async {
      final f = find.text(text).last;
      await tester.ensureVisible(f);
      await tester.pump();
      await tester.tap(f);
      await settle(tester);
    }

    Future<void> open(WidgetTester tester, Size size, double scale) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(const GymManeApp());
      fit.goPlan();
      await settle(tester);
    }

    Future<void> close(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    }

    for (final size in const [Size(320, 640), Size(360, 780)]) {
      testWidgets('from the first question to a plan at ${size.width}', (tester) async {
        await open(tester, size, 1.3);
        await press(tester, t.epGoalLose);
        expect(find.text(t.epGoalQ), findsOneWidget);
        await press(tester, titleCase(t.epNext));
        await press(tester, titleCase(t.epNext));
        await press(tester, t.epMoveLight);
        expect(find.text(t.epMoveQ), findsOneWidget);
        await press(tester, titleCase(t.epNext));
        expect(find.text(t.epTrainQ), findsOneWidget);
        await press(tester, '3');
        expect(fit.handleBack(), isTrue);
        await settle(tester);
        expect(find.text(t.epMoveQ), findsOneWidget);
        await press(tester, titleCase(t.epNext));
        await press(tester, titleCase(t.epNext));
        expect(find.text(t.epTargetQ), findsOneWidget);
        await press(tester, titleCase(t.epNext));
        await press(tester, t.epStyleVegetarian);
        await press(tester, titleCase(t.epNext));
        expect(find.text(t.epFactPregnant), findsNothing);
        expect(find.text(titleCase(t.epPickOne)), findsOneWidget);
        await press(tester, t.epFactNone);
        await press(tester, titleCase(t.epSeePlan));
        expect(find.text(t.epPaceGentle), findsOneWidget);
        expect(find.text(t.epPaceFaster), findsOneWidget);
        expect(find.text(t.epBest), findsOneWidget);
        await press(tester, t.epPaceGentle);
        await press(tester, titleCase(t.epUse));
        expect(fit.energyPlan!.pace, PlanPace.gentle);
        expect(fit.energyPlan!.style, EatStyle.vegetarian);
        expect(fit.activeGoals.kcal, fit.energyPlan!.kcal);
        expect(find.text(t.epToday), findsOneWidget);
        final list = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
        for (var y = 0.0; y < list.maxScrollExtent; y += 300) {
          list.jumpTo(y);
          await tester.pump();
          expect(tester.takeException(), isNull);
        }
        await press(tester, t.epChange);
        expect(find.text(t.epGoalQ), findsOneWidget);
        expect(fit.handleBack(), isTrue);
        await settle(tester);
        expect(find.text(t.epToday), findsOneWidget);
        await close(tester);
      });

      testWidgets('someone under 18 sees habits, not numbers at ${size.width}', (tester) async {
        fit.profile.age = 16;
        await open(tester, size, 1.3);
        expect(find.text(t.epGoalLose), findsNothing);
        expect(find.text(t.epGoalRecomp), findsNothing);
        await press(tester, t.epGoalHealthy);
        expect(find.text(t.epGoalQ), findsOneWidget);
        await press(tester, titleCase(t.epNext));
        await press(tester, titleCase(t.epNext));
        await press(tester, t.epMoveSitting);
        await press(tester, titleCase(t.epNext));
        await press(tester, titleCase(t.epNext));
        expect(find.text(t.epTargetQ), findsNothing);
        await press(tester, t.epStyleJain);
        await press(tester, titleCase(t.epNext));
        await press(tester, t.epFactUnsaid);
        await press(tester, titleCase(t.epSeePlan));
        expect(find.text(t.epNoteMinor), findsOneWidget);
        expect(find.text(t.epHabitsTitle), findsOneWidget);
        expect(find.textContaining('kcal'), findsNothing);
        await press(tester, titleCase(t.epUse));
        expect(fit.energyPlan!.habits, isTrue);
        expect(find.textContaining('kcal'), findsNothing);
        await close(tester);
      });
    }

    testWidgets('pounds and kilojoules', (tester) async {
      fit.setUnits('lb');
      fit.setUseKj(true);
      final p = fit.planInput(goal: PlanGoal.lose, sessions: 3, targetKg: 74, safety: none);
      fit.useEnergyPlan(p, option: p.options[1]);
      expect(fit.energyPlan!.kcal, 1990);
      await open(tester, const Size(360, 780), 1.3);
      expect(find.textContaining('8,326 kJ'), findsWidgets);
      expect(find.textContaining('kcal'), findsNothing);
      fit.goPlan();
      await press(tester, t.epChange);
      await press(tester, titleCase(t.epNext));
      expect(find.text('176.4 lb'), findsOneWidget);
      await close(tester);
    });

    testWidgets('the Food page offers it once, and the goals sheet always', (tester) async {
      await open(tester, const Size(360, 780), 1.3);
      fit.goNutritionTab();
      await settle(tester);
      expect(find.text(t.epCardTitle), findsOneWidget);
      fit.hidePlanCard();
      await settle(tester);
      expect(find.text(t.epCardTitle), findsNothing);
      showGoalsSheet(tester.element(find.byType(Scaffold).first));
      await settle(tester);
      await press(tester, t.epTitle);
      expect(fit.route, 'plan');
      expect(find.text(t.epGoalQ), findsOneWidget);
      await close(tester);
    });

    testWidgets('onboarding ends with an optional link to the plan', (tester) async {
      fit.onboarded = false;
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      expect(find.text(t.startPlanTitle), findsNothing);
      tester.state<ScrollableState>(find.byType(Scrollable).first).position;
      final pages = tester.widget<PageView>(find.byType(PageView)).controller!;
      pages.jumpToPage(7);
      await settle(tester);
      await press(tester, t.startPlanTitle);
      expect(fit.onboarded, isTrue);
      expect(fit.route, 'plan');
      await close(tester);
    });
  });
}

List<String> planFoodNames(EatStyle style) => [
      for (final (slug, _, styles) in kProteinIdeas)
        if (styles.contains(style)) slug,
    ];
