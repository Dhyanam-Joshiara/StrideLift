import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/food_rules.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart' show BodyweightEntry;
import 'package:gymmane/screens/nutrition_screen.dart' show showGoalsSheet;
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/meal_ai.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/food_limits.dart';
import 'package:gymmane/widgets/ui_kit.dart' show titleCase;
import 'package:shared_preferences/shared_preferences.dart';

void riya([int age = 16]) {
  fit.profile
    ..sex = 'female'
    ..age = age
    ..heightCm = 158
    ..weightKg = 50
    ..weeklyGoal = 2;
  fit.bodyKnown = true;
}

const goals800 = NutritionGoals(kcal: 800, protein: 40, carbs: 100, fat: 27);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
    fit.setUseKj(false);
    riya();
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
  });

  group('the rules by age', () {
    FoodRules at(int? age) => FoodRules(age: age, male: false, heightCm: 158, weightKg: 50);

    test('16 and 17 are growing, 18 is an adult, unknown gets the adult floors', () {
      for (final age in [16, 17]) {
        final r = at(age);
        expect([r.minor, r.mayFast, r.mayAimWeight, r.offersSupplements, r.holdsWeight], [true, false, false, false, true]);
        expect(r.judge(60), GoalWeight.notNow);
      }
      for (final age in [18, null]) {
        final r = at(age);
        expect([r.minor, r.mayFast, r.mayAimWeight, r.offersSupplements, r.holdsWeight], [false, true, true, true, false]);
        expect(r.judge(46.5), GoalWeight.fine);
        expect(r.judge(46), GoalWeight.low);
        expect(r.safeWeight(38), 46.5);
      }
    });

    test('the lowest calories, by hand', () {
      final body = fit.planInput();
      expect(body.resting, 1246.5);
      expect(body.maintenance, closeTo(1668.07, 0.01));
      expect(at(16).lowestKcal(body), 1670);
      expect(at(18).lowestKcal(body), 1200);
      expect(at(null).lowestKcal(body), 1200);
      expect(const FoodRules(male: true).lowestKcal(body), 1500);
      const thin = FoodRules(age: 25, male: false, heightCm: 158, weightKg: 45);
      expect(thin.holdsWeight, isTrue);
      expect(thin.lowestKcal(body), 1670);
    });

    test('without a height a goal weight can only go up', () {
      const r = FoodRules(age: 30, male: false, weightKg: 60);
      expect(r.judge(55), GoalWeight.needsHeight);
      expect(r.judge(65), GoalWeight.fine);
      expect(const FoodRules(age: 30).judge(65), GoalWeight.needsHeight);
    });
  });

  group('every door', () {
    test('a calorie goal is never under the limit, from 16 to unknown age', () {
      for (final (age, low) in [(16, 1670), (18, 1200)]) {
        riya(age);
        fit.setOwnCalories(800);
        expect(fit.nutritionGoals.kcal, low);
        fit.setNutritionGoals(goals800);
        expect(fit.nutritionGoals.kcal, low);
        fit.splitRestGoals(true);
        expect(fit.restGoals!.kcal, low);
        fit.setRestGoals(goals800);
        expect(fit.restGoals!.kcal, low);
        fit.setRestGoals(null);
        fit.useSuggestedGoals();
        expect(fit.nutritionGoals.kcal, greaterThanOrEqualTo(low));
      }
      fit.profile.open.add('age');
      fit.setOwnCalories(800);
      expect(fit.nutritionGoals.kcal, 1200);
    });

    test('a goal weight of 38 kg is refused for everyone, under 18 there is none', () {
      riya(18);
      fit.setWeightGoal(38);
      expect(fit.weightGoalKg, 0);
      fit.setWeightGoal(47);
      expect(fit.weightGoalKg, 47);
      riya();
      fit.setWeightGoal(52);
      fit.setWeightAim('lose');
      expect(fit.effectiveWeightAim, '');
      expect(fit.weightView(48), isNull);
    });

    test('fasting ends quietly and cannot start under 18', () {
      riya(20);
      fit.startFast(at: DateTime.now().subtract(const Duration(hours: 3)));
      expect(fit.fasting, isTrue);
      fit.updateProfile(birthday: DateTime(DateTime.now().year - 16));
      expect(fit.profile.age, lessThan(18));
      expect(fit.fasting, isFalse);
      expect(fit.fasts.length, 1);
      fit.startFast();
      expect(fit.fasting, isFalse);
      expect(fit.fastOffered, isFalse);
      fit.setRamadan(true);
      expect(fit.ramadanOn, isFalse);
    });

    test('supplements are not offered, but what is there stays', () {
      expect([fit.showsSupplements, fit.showsShake, fit.suggestsSupplements], [false, false, false]);
      fit.addSupplement('Vitamin D');
      expect([fit.showsSupplements, fit.suggestsSupplements], [true, false]);
      riya(18);
      expect([fit.showsShake, fit.suggestsSupplements], [true, false]);
    });

    test('protein is one number in goals and both tools', () {
      fit.updateProfile(name: 'Riya');
      expect(fit.suggestedGoals.protein, 60);
      expect(fit.calMacros.protein, 60);
      expect(fit.protGrams, 60);
      fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy));
      expect(fit.activeGoals.protein, 60);
    });

    test('playing with the calorie tool does not move the food goal', () {
      riya(30);
      fit.updateProfile(name: 'Asha');
      final was = fit.suggestedGoals.kcal;
      expect(was, (1176.5 * fit.profile.activity).round());
      fit.bumpCalAge(40);
      fit.bumpCalWeight(-10);
      expect(fit.suggestedGoals.kcal, was);
    });

    test('the text for an AI never asks for a deficit under 18', () {
      String text(bool growing) => buildMealAiPrompt(MealAiBrief(
          language: 'English', day: true, mealId: 'lunch', mealLabel: 'Lunch', slots: const [('lunch', 'Lunch')],
          kcal: 1670, protein: 60, carbs: 200, fat: 50, options: 1, growing: growing));
      expect(text(true), contains('Never plan a calorie deficit'));
      expect(text(false), isNot(contains('deficit')));
    });
  });

  group('a saved goal that breaks the rules', () {
    Map<String, dynamic> backup(int age) {
      riya(age);
      fit.bodyweight.add(BodyweightEntry(DateTime.now(), 50));
      final map = (jsonDecode(jsonEncode(fit.toJson())) as Map).cast<String, dynamic>();
      final food = (map['nutrition'] as Map).cast<String, dynamic>();
      food['goals'] = goals800.toJson();
      food['goalsSet'] = true;
      food['rest'] = goals800.toJson();
      food['goalLog'] = [GoalRecord(shiftDays(todayDate(), -9), goals800, null).toJson()];
      food['wGoal'] = 38;
      food['wAim'] = 'lose';
      food['fast'] = {'h': 16, 'on': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String()};
      return {...map, 'nutrition': food};
    }

    test('is made safe once, with one sentence, under 18', () {
      fit.applyBackup(backup(16));
      expect(fit.nutritionGoals.kcal, 1670);
      expect(fit.restGoals!.kcal, 1670);
      expect(fit.goalsFor(shiftDays(todayDate(), -5)).kcal, 1670);
      expect(fit.nutritionGoals.protein, 60);
      expect([fit.weightGoalKg, fit.weightAim, fit.fasting], [0, '', false]);
      expect(LimitNotes.texts(), [t.limGrowingGoal('1,670 kcal'), t.limWeightGone]);
      fit.closeLimitNotes();
      fit.keepLimits();
      expect(LimitNotes.texts(), isEmpty);
    });

    test('for an adult it goes to the floor of My plan', () {
      fit.applyBackup(backup(18));
      expect(fit.nutritionGoals.kcal, 1200);
      expect(fit.weightGoalKg, 46.5);
      expect(fit.fasting, isTrue);
      expect(LimitNotes.texts(), [t.limFloor('1,200 kcal'), t.limWeightLow('46.5 kg')]);
    });

    test('a low goal without a history does not count as reached on earlier days', () {
      fit.logQuick('Dal', const Macros(kcal: 780));
      fit.nutritionGoals = goals800;
      fit.nutritionGoalsSet = true;
      fit.keepLimits();
      expect(fit.goalsFor(todayDate()).kcal, 1670);
      expect(fit.weekNutrition()!.kcalMet, 0);
      expect(fit.goalHistory.map((g) => g.goals.kcal), everyElement(1670));
    });

    test('a normal goal stays as it is', () {
      riya(30);
      fit.setNutritionGoals(const NutritionGoals(kcal: 1500, protein: 80, carbs: 170, fat: 50));
      fit.setWeightGoal(48);
      final was = jsonEncode(fit.nutritionGoals.toJson());
      fit.updateProfile(name: 'Asha');
      expect(jsonEncode(fit.nutritionGoals.toJson()), was);
      expect(fit.weightGoalKg, 48);
      expect(fit.limitNotes, isEmpty);
    });

    test('hidden numbers stay hidden in the sentence', () {
      fit.applyBackup(backup(16));
      fit.setTracker(Tracker.calories, false);
      expect(LimitNotes.texts().join(), isNot(contains('kcal')));
    });

    test('a plan to lose becomes habits when the person is under 18', () {
      riya(18);
      final p = fit.planInput(goal: PlanGoal.lose, safety: const PlanSafety({}));
      fit.useEnergyPlan(p, option: p.options.last);
      expect(fit.energyPlan!.habits, isFalse);
      fit.updateProfile(ageDelta: -1);
      expect(fit.energyPlan!.habits, isTrue);
      expect(fit.nutritionGoals.kcal, greaterThanOrEqualTo(fit.lowestCalories));
    });
  });

  group('doors on the screen', () {
    Future<BuildContext> open(WidgetTester tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const GymManeApp());
      fit.goNutrition();
      await tester.pump(const Duration(seconds: 1));
      return tester.element(find.byType(Scaffold).first);
    }

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 120));
      }
    }

    Future<void> close(WidgetTester tester) async {
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
    }

    testWidgets('a fast asks for the birthday first when the age is not known', (tester) async {
      fit.profile.open.add('age');
      final ctx = await open(tester);
      var may = true;
      oldEnoughToFast(ctx).then((v) => may = v);
      await settle(tester);
      expect(find.text(t.limFastTitle), findsOneWidget);
      await tester.tap(find.text(t.todayNotNow));
      await settle(tester);
      expect(may, isFalse);
      await close(tester);
    });

    testWidgets('typing 800 sets the lowest and says why, typing 38 kg saves nothing and says why', (tester) async {
      riya(30);
      final ctx = await open(tester);
      typeCalories(ctx, 800, fit.setOwnCalories);
      await settle(tester);
      expect(fit.nutritionGoals.kcal, 1200);
      expect(find.text(t.limFloor('1,200 kcal')), findsOneWidget);
      await tester.tap(find.text(titleCase(t.apGotIt)));
      await settle(tester);
      askWeightGoal(ctx);
      await settle(tester);
      await tester.enterText(find.byType(EditableText).last, '38');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await settle(tester);
      expect(fit.weightGoalKg, 0);
      expect(find.text(t.epTargetLow('46.5 kg')), findsOneWidget);
      await close(tester);
    });

    testWidgets('under 18 a goal weight is explained, not asked', (tester) async {
      final ctx = await open(tester);
      askWeightGoal(ctx);
      await settle(tester);
      expect(find.text(t.limWeightGrown), findsOneWidget);
      expect(find.byType(EditableText), findsNothing);
      await close(tester);
    });
  });

  for (final (size, scale) in [(const Size(320, 640), 1.6), (const Size(393, 852), 1.0)]) {
    testWidgets('the Food page and the goals tell it at ${size.width}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
      fit.setOwnCalories(1700);
      fit.nutritionGoals = goals800;
      fit.keepLimits();
      await tester.pumpWidget(const GymManeApp());
      fit.goNutrition();
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(tester.takeException(), isNull);
      expect(find.text(t.limGrowingGoal('1,670 kcal')), findsOneWidget);
      expect(find.text(t.fastStart), findsNothing);
      final ctx = tester.element(find.byType(LimitNotes));
      showGoalsSheet(ctx);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text(t.limGrowing), findsOneWidget);
      expect(find.text(t.weightGoalLabel), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  }
}
