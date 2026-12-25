import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderBox, RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/home_day.dart' show NextThing;
import 'package:gymmane/models/meal_line.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart' show BodyweightEntry;
import 'package:gymmane/screens/nutrition_screen.dart' show showEntrySheet, showGoalsSheet;
import 'package:gymmane/screens/wellness_screen.dart' show WellnessChart;
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/home_next.dart' show foodNames, homeNext;
import 'package:gymmane/widgets/ruler_picker.dart' show RulerPicker;
import 'package:gymmane/widgets/ui_kit.dart' show PrimaryButton, titleCase;
import 'package:gymmane/widgets/week_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
      ..age = 34
      ..heightCm = 180
      ..weightKg = 80;
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
  });

  group('high blood pressure or regular medicines', () {
    const pressure = PlanSafety({HealthFact.pressure});
    EnergyInput lose(PlanSafety safety) => EnergyInput(
        sex: 'male', age: 45, heightCm: 172, weightKg: 88, goal: PlanGoal.lose, sessions: 3, safety: safety);

    test('leads to the gentle pace and a word with the doctor, water and protein stay', () {
      final p = lose(pressure), other = lose(const PlanSafety({}));
      expect([for (final o in other.options) o.pace], PlanPace.values);
      expect([for (final o in p.options) o.pace], [PlanPace.gentle]);
      expect(p.notes, contains(PlanNote.pressure));
      expect(p.waterMl, other.waterMl);
      expect(p.waterMl, isNotNull);
      expect(p.proteinPerKg, other.proteinPerKg);
      expect(p.habitsOnly, isFalse);
    });

    test('is saved, old answers load, and an older app reads it as careful', () {
      PlanSafety? back(PlanSafety s) => PlanSafety.fromJson(jsonDecode(jsonEncode(s.toJson())));
      expect(back(pressure)!.facts, {HealthFact.pressure});
      const both = PlanSafety({HealthFact.pressure, HealthFact.eating, HealthFact.kidney});
      expect(back(both)!.facts, both.facts);
      expect(PlanSafety.fromJson({'said': true, 'facts': ['heart']})!.facts, {HealthFact.heart});
      expect(PlanSafety.fromJson({'said': true, 'facts': <String>[]})!.said, isTrue);
      expect(pressure.toJson()['facts'], ['pressure']);
      expect(both.toJson()['facts'], isNot(contains('pressure')));
      expect(PlanSafety.fromJson({'said': true, 'facts': ['newer']})!.said, isFalse);
    });

    test('asks for the doctor before a hard race programme, not more', () {
      final plain = fit.missionCare;
      fit.setPlanSafety(pressure);
      expect(fit.raceCare, {RaceCare.pressure});
      expect(fit.missionCare, plain);
      expect(fit.waterReminderOffered, isTrue);
      expect(fit.fastNeedsDoctor, isFalse);
    });
  });

  test('Your week shows what a person who only logs food does', () {
    final from = shiftDays(fit.weekStartDate, -7);
    final noon = from.add(const Duration(hours: 12));
    for (var i = 0; i < 3; i++) {
      fit.setNutritionDay(shiftDays(from, i));
      fit.logQuick('Dal', const Macros(kcal: 300, protein: 12));
    }
    fit.setNutritionDay(from);
    fit.addWater(250);
    fit.bodyweight
      ..add(BodyweightEntry(noon, 78))
      ..add(BodyweightEntry(shiftDays(from, 5).add(const Duration(hours: 8)), 77.5));
    final w = weekSummary(from);
    expect([for (final r in weekRows(w)) (r.$1, r.$2)], [
      (t.repFoodDays, '3'),
      (t.wkWater, '1'),
      (t.repWeight, t.repFromTo('78 kg', '77.5 kg')),
    ]);
    expect(weekShareText(w), isNot(contains('kg')));
    expect(weekShareText(w), isNot(contains(t.wkStatWorkouts)));
  });

  group('a peg is a measure', () {
    LineAmount amount(String line) {
      final book = LineBook();
      final items = book.parse(line);
      expect(items.length, 1, reason: line);
      final id = book.match(items.single.key).ids.first;
      return foodAmount(fit.currentFood(id)!, items.single);
    }

    test('30 ml, a large one 60 ml, and asked when the size is not said', () {
      expect((amount('rum 2 peg').count, amount('rum 2 peg').rough), (60, true));
      expect((amount('2 small peg whiskey').count, amount('2 small peg whiskey').rough), (60, false));
      expect((amount('1 large peg rum').count, amount('1 large peg rum').rough), (60, false));
      expect(LineBook().match(LineBook().parse('rum 2 peg').single.key).ids.first, 'a:rum');
    });
  });

  test('a total is the sum of the rows as they are shown', () {
    for (final kcal in [205.4, 98.4, 92.4]) {
      fit.logQuick('Food', Macros(kcal: kcal, protein: 1), meal: Meal.breakfast);
    }
    final foods = fit.entriesOn(todayDate());
    expect([for (final e in foods) fit.energyOf(e.total.kcal)], [205, 98, 92]);
    expect(fit.energySum(foods), 395);
    expect(fit.energyOf(fit.totalOn(todayDate()).kcal), 396);
    expect(fit.energyOfFoods(foods), contains('395'));
  });

  test('names in the middle of a sentence are small, Chai too', () {
    FoodEntry food(String name) => FoodEntry(id: name, at: DateTime.now(), meal: Meal.breakfast, name: name, per: Macros.zero);
    expect(foodNames([food('Poha'), food('Masala Chai')]), t.partAnd('Poha', 'masala chai'));
    expect(foodNames([food('Poha'), food('Peanut Butter (PB)')]), t.partAnd('Poha', 'peanut butter (PB)'));
  });

  test('the evening minute is not hidden by a question, and rows stay after Good night', () {
    fit.profile.since = shiftDays(todayDate(), -5);
    for (var d = 0; d < 5; d++) {
      fit.setNutritionDay(shiftDays(todayDate(), -d));
      fit.logQuick('Dal', const Macros(kcal: 300), meal: Meal.lunch);
      fit.logQuick('Roti', const Macros(kcal: 100), meal: d == 0 ? Meal.breakfast : Meal.dinner);
      fit.addWater(250);
    }
    fit.setNutritionDay(todayDate());
    final now = atClock(todayDate(), 21, 0);
    expect(fit.nudgeAskWaiting, isTrue);
    expect(fit.homeExtra(now)?.kind, HomeExtraKind.evening);
    final before = homeNext(now);
    expect(before, [NextThing.food, NextThing.water]);
    fit.closeEvening();
    expect(homeNext(now), before);
    expect(fit.homeExtra(now)?.kind, HomeExtraKind.reminders);
  });

  group('screens', () {
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 9; i++) {
        await tester.pump(const Duration(milliseconds: 120));
      }
    }

    Future<BuildContext> open(WidgetTester tester, VoidCallback go, [Size size = const Size(320, 640), double scale = 1.6]) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.nudgeAsked = true;
      await tester.pumpWidget(const GymManeApp());
      go();
      await settle(tester);
      return tester.element(find.byType(Scaffold).first);
    }

    Future<void> close(WidgetTester tester) async {
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    }

    for (final (size, scale) in [(const Size(320, 640), 1.6), (const Size(393, 852), 1.0)]) {
      testWidgets('an amount can always be saved and Back asks first at ${size.width}', (tester) async {
        fit.logQuick('Vegetable upma with coconut chutney', const Macros(kcal: 300, protein: 8), meal: Meal.breakfast);
        final entry = fit.entriesOn(todayDate()).single;
        final ctx = await open(tester, fit.goNutritionTab, size, scale);
        showEntrySheet(ctx, entry);
        await settle(tester);
        final save = find.widgetWithText(PrimaryButton, titleCase(t.save));
        expect(tester.getBottomLeft(save).dy, lessThanOrEqualTo(size.height));
        final ruler = find.byType(RulerPicker);
        await tester.drag(ruler, const Offset(-60, 0));
        await settle(tester);
        await tester.binding.handlePopRoute();
        await settle(tester);
        expect(find.text(t.keepTitle), findsOneWidget);
        expect(fit.entriesOn(todayDate()).single.servings, 1);
        await tester.tap(find.text(titleCase(t.save)).last);
        await settle(tester);
        expect(fit.entriesOn(todayDate()).single.servings, greaterThan(1));
        await close(tester);
      });
    }

    testWidgets('water alone, without the shake card, is drawn', (tester) async {
      fit.setTracker(Tracker.shake, false);
      await open(tester, fit.goNutritionTab);
      await close(tester);
    });

    testWidgets('water and protein show the whole goal', (tester) async {
      await open(tester, fit.goNutritionTab);
      final unit = find.text('/ ${fit.waterLabel(fit.activeGoals.waterMl)}', skipOffstage: false);
      expect(unit, findsOneWidget);
      expect(tester.renderObject<RenderParagraph>(find.descendant(of: unit, matching: find.byType(RichText), skipOffstage: false)).didExceedMaxLines, isFalse);
      await close(tester);
    });

    testWidgets('Progress offers a report to someone who logs only food, and the line is readable', (tester) async {
      fit.logQuick('Dal', const Macros(kcal: 300));
      final semantics = tester.ensureSemantics();
      await open(tester, fit.goProgress);
      expect(find.bySemanticsLabel(t.reportTitle), findsWidgets);
      final line = find.text(t.pgNextLap, skipOffstage: false);
      await tester.scrollUntilVisible(line, 300, scrollable: find.byType(Scrollable).first);
      expect(find.ancestor(of: line, matching: find.byType(FittedBox)), findsNothing);
      semantics.dispose();
      await close(tester);
    });

    testWidgets('the days under the sleep chart stay on one line', (tester) async {
      final wake = shiftDays(todayDate(), -1).add(const Duration(hours: 7));
      fit.saveSleep(bed: wake.subtract(const Duration(hours: 7)), wake: wake, quality: 3);
      await open(tester, () => fit.pushRoute('wellness'));
      await tester.scrollUntilVisible(find.byType(WellnessChart, skipOffstage: false), 200, scrollable: find.byType(Scrollable).first);
      final days = find.descendant(of: find.byType(WellnessChart), matching: find.byType(Text));
      expect(days.evaluate().length, inInclusiveRange(3, 7));
      expect(find.descendant(of: find.byType(WellnessChart), matching: find.text('${todayDate().day}')), findsOneWidget);
      for (final e in days.evaluate()) {
        expect((e.findRenderObject()! as RenderBox).size.height, lessThan(30));
      }
      await close(tester);
    });

    testWidgets('the goal notes stand under their own row', (tester) async {
      fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy, safety: const PlanSafety({})),
          option: fit.planInput(goal: PlanGoal.healthy, safety: const PlanSafety({})).options.first);
      final ctx = await open(tester, fit.goNutritionTab, const Size(393, 3000), 1);
      showGoalsSheet(ctx);
      await settle(tester);
      double y(String text) => tester.getTopLeft(find.text(text)).dy;
      expect(y(t.epBurnedHint), greaterThan(y(t.addBurnedLabel)));
      expect(y(t.epBurnedHint), lessThan(y(t.weightGoalLabel)));
      expect(find.text(t.goalsFromPlanWhy), findsOneWidget);
      await close(tester);
    });
  });
}
