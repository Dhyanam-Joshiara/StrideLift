import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/run_details.dart';
import 'package:gymmane/models/run_fuel.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/models/usual_meal.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/fuel_line.dart';
import 'package:gymmane/widgets/look/thali.dart';
import 'package:gymmane/widgets/tour_target.dart';
import 'package:gymmane/widgets/ui_kit.dart' show sentenceCase;
import 'package:shared_preferences/shared_preferences.dart';

FoodItem food(String slug) => FoodLibrary.byId('a:$slug')!.item('en');

DateTime day(int by) => shiftDays(todayDate(), by);

List<FoodEntry> eat(List<String> slugs, Meal meal, int daysAgo, {int hour = 13, int minute = 10, double servings = 1}) {
  final at = atClock(day(-daysAgo), hour, minute).add(const Duration(seconds: 5));
  final foods = [for (final s in slugs) fit.logFood(food(s), meal: meal, servings: servings)];
  for (final (i, e) in foods.indexed) {
    final k = fit.foodLog.indexWhere((x) => x.id == e.id);
    fit.foodLog[k] = e.copyWith(at: at.add(Duration(seconds: i)));
  }
  fit.notifyListeners();
  return foods;
}

void ran(int daysAgo, int hour, [int minute = 0]) {
  fit.sessions.add(LoggedSession(atClock(day(-daysAgo), hour, minute).add(const Duration(minutes: 30)), 30 * 60,
      [LoggedExercise('outdoor-run', 'Run', 'cardio', [LoggedSet(1, 0, sec: 1800, km: 5)])]));
  fit.persistNow();
}

FoodEntry named(String name) => FoodEntry(id: name, at: DateTime(2026), meal: Meal.lunch, name: name);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
    FoodLibrary.parseDishes(File('assets/data/dishes.tsv').readAsStringSync());
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.nutritionDay = todayDate();
  });

  group('the usual meal', () {
    List<List<FoodEntry>> week(List<String> days) =>
        [for (final d in days) [for (final f in d.split(' ')) if (f.isNotEmpty) named(f)]];
    String? found(List<String> days) => usualMeal(week(days))?.foods.map((e) => e.name).join(' ');

    test('needs the same meal on two of the last seven days', () {
      expect(found([]), isNull);
      expect(found(['roti dal']), isNull);
      expect(found(['roti dal', '', 'roti dal']), 'roti dal');
      expect(found(['roti dal', '', '', '', '', '', '', 'roti dal']), isNull, reason: 'the eighth day does not count');
    });

    test('is always a meal that was really eaten, the newest one', () {
      expect(found(['roti dal curd', 'roti dal']), 'roti dal curd');
      final mixed = usualMeal(week(['rice rajma', 'roti dal', 'rice rajma', 'roti dal']));
      expect(mixed!.foods.map((e) => e.name), ['rice', 'rajma'], reason: 'never a mix of two meals');
      expect((mixed.times, mixed.daysAgo), (2, 1));
    });

    test('two meals are the same when two thirds of all foods are the same', () {
      expect(sameMeal({'a', 'b', 'c'}, {'a', 'b'}), isTrue);
      expect(sameMeal({'a', 'b', 'c'}, {'a', 'b', 'd'}), isFalse);
      expect(sameMeal({'poha', 'chai'}, {'idli', 'chai'}), isFalse);
      expect(sameMeal({}, {}), isFalse);
      expect(found(['poha chai', 'idli chai', 'dosa chai']), isNull, reason: 'chai alone is not a breakfast');
    });

    test('the most frequent wins', () {
      expect(found(['a b', 'c d', 'c d', 'a b', 'c d']), 'c d');
    });

    test('foods without a name are left out', () {
      final days = week(['roti', 'roti']);
      days.first.add(named(''));
      expect(usualMeal(days)!.foods, hasLength(1));
    });
  });

  group('the plate', () {
    test('suggests the habit, logs it only on a tap, and forgets it with undo', () {
      expect(fit.usualFor(Meal.lunch), isNull);
      eat(['roti', 'dahi'], Meal.lunch, 3, servings: 2);
      expect(fit.usualFor(Meal.lunch), isNull);
      eat(['roti', 'dahi'], Meal.lunch, 1, servings: 3);
      final usual = fit.usualFor(Meal.lunch)!;
      expect(usual.foods.map((e) => e.servings), [3, 3], reason: 'the amounts of the last time');
      expect(fit.usualFor(Meal.dinner), isNull);
      expect(fit.entriesOn(todayDate()), isEmpty, reason: 'nothing is logged by looking');
      final added = fit.logIdea(fit.plateIdea(Meal.lunch)!, Meal.lunch);
      expect(fit.entriesOn(todayDate()).map((e) => e.foodId), ['a:roti', 'a:dahi']);
      expect(fit.usualFor(Meal.lunch), isNull, reason: 'it is logged now');
      for (final e in added) {
        fit.removeEntry(e.id);
      }
      expect(fit.usualFor(Meal.lunch), isNotNull);
    });

    test('yesterday has its own seven days, the future none', () {
      eat(['roti'], Meal.lunch, 2);
      eat(['roti'], Meal.lunch, 8);
      expect(fit.usualFor(Meal.lunch), isNull);
      fit.setNutritionDay(day(-1));
      expect(fit.usualFor(Meal.lunch)!.times, 2);
      fit.setNutritionDay(day(1));
      expect(fit.usualFor(Meal.lunch), isNull);
    });

    test('is empty while fasting, after an eating disorder answer, with a meal photo and after "not today"', () {
      eat(['roti'], Meal.lunch, 1);
      eat(['roti'], Meal.lunch, 2);
      expect(fit.usualFor(Meal.lunch), isNotNull);
      fit.setTracker(Tracker.fasting, true);
      fit.startFast();
      expect(fit.usualFor(Meal.lunch), isNull);
      fit.cancelFast();
      expect(fit.usualFor(Meal.lunch), isNotNull);
      fit.saveMemo(todayDate(), Meal.lunch, note: 'at a wedding');
      expect(fit.usualFor(Meal.lunch), isNull);
      fit.saveMemo(todayDate(), Meal.lunch);
      fit.closeUsual(Meal.lunch);
      expect(fit.usualFor(Meal.lunch), isNull);
      final saved = fit.toJson();
      fit.resetAllData();
      expect(fit.toJson().containsKey('plate'), isFalse);
      expect(fit.tryApplyBackup(saved), isTrue);
      expect(fit.usualFor(Meal.lunch), isNull, reason: 'saved for the day');
      fit.closeUsual(Meal.lunch, on: true);
      expect(fit.usualFor(Meal.lunch), isNotNull);
      fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
      expect(fit.usualFor(Meal.lunch), isNull);
      expect(fit.plateNumbers, isFalse);
    });

    test('hidden calories hide the numbers of the plate', () {
      expect(fit.plateNumbers, isTrue);
      fit.setTracker(Tracker.calories, false);
      expect(fit.plateNumbers, isFalse);
    });
  });

  group('the order of a run day', () {
    const h = 60;
    FuelDay plan({int run = 18 * h, int now = 9 * h, Map<String, int> had = const {}, Map<String, int> usual = const {}, bool snack = true}) =>
        fuelDay(
          run: run,
          now: now,
          snack: snack,
          logged: [for (final e in had.entries) (meal: e.key, minute: e.value)],
          usual: [for (final e in usual.entries) (meal: e.key, minute: e.value)],
        );
    String line(FuelDay d) => [
          for (final (i, s) in d.stops.indexed) '${i == d.next ? '>' : ''}${s.kind == FuelKind.meal ? s.meal : s.kind.name}${s.done ? '*' : ''}',
        ].join(' ');

    test('meals, a light snack 90 minutes before, the run, the next meal', () {
      const usual = {'breakfast': 8 * h, 'lunch': 13 * h, 'dinner': 20 * h};
      expect(line(plan(had: {'breakfast': 8 * h, 'lunch': 13 * h}, usual: usual, now: 15 * h)), 'breakfast* lunch* >snack run dinner');
      expect(plan(usual: usual).stops[2].minute, 16 * h + 30);
      expect(line(plan(had: {'breakfast': 8 * h}, usual: usual, now: 10 * h)), 'breakfast* >lunch snack run dinner');
      expect(line(plan(had: {'breakfast': 8 * h, 'lunch': 13 * h}, usual: usual, now: 17 * h + 30)), 'breakfast* lunch* >run dinner');
    });

    test('a meal that was not logged is never the next stop for longer than an hour', () {
      const usual = {'breakfast': 8 * h, 'lunch': 13 * h};
      expect(line(plan(usual: usual, now: 8 * h + 50)), '>breakfast lunch snack run');
      expect(line(plan(usual: usual, now: 12 * h)), 'breakfast >lunch snack run');
    });

    test('no snack when a meal is close, at night, or when it is not wanted', () {
      expect(line(plan(had: {'snacks': 16 * h}, now: 16 * h + 10)), 'snacks* >run');
      expect(line(plan(usual: {'snacks': 16 * h + 30}, now: 15 * h)), '>snacks run');
      expect(line(plan(run: 6 * h, now: 4 * h, usual: {'breakfast': 8 * h})), '>run breakfast');
      expect(line(plan(snack: false, usual: {'lunch': 13 * h})), '>lunch run');
    });

    test('five stops at most, the run always stays', () {
      final many = {for (var i = 0; i < 9; i++) 'm$i': (7 + i) * h};
      final d = plan(had: many, usual: {'dinner': 20 * h}, now: 16 * h);
      expect(d.stops, hasLength(kFuelMost));
      expect(line(d), 'm7* m8* >snack run dinner');
    });
  });

  test('a usual time needs three times that lie close together', () {
    expect(middleMinute([600, 620]), isNull);
    expect(middleMinute([600, 620, 640]), 615);
    expect(middleMinute([420, 1080, 760], near: 90), isNull);
    expect(middleMinute([420, 430, 1080], near: 90), 435);
  });

  group('a run today', () {
    test('comes only from a plan or a race', () {
      ran(1, 18);
      expect(fit.fuelRun, isNull);
      fit.startRunProgram(RunPlan(goal: RunGoal.tenK, days: RunPlan.usualDays[3]!, from: todayDate()));
      expect(fit.fuelRun?.run, fit.runToday);
      fit.endRunProgram();
      fit.saveRace(GoalRace('r', name: 'City run', date: todayDate(), km: 10));
      expect(fit.fuelRun?.race?.name, 'City run');
    });

    test('its time comes from earlier runs or from the person', () {
      fit.saveRace(GoalRace('r', name: '', date: todayDate(), km: 10));
      expect(fit.fuelRunMinute, isNull);
      expect(fit.fuelToday(atClock(todayDate(), 9, 0)), isNull, reason: 'without a time there is no order');
      for (final i in [2, 4, 6]) {
        ran(i, 18);
      }
      expect(fit.fuelRunMinute, 18 * 60);
      fit.setFuelRunMinute(7 * 60);
      expect(fit.fuelRunMinute, 7 * 60);
      final saved = fit.toJson();
      fit.resetAllData();
      expect(fit.fuelRunMinute, isNull);
      fit.tryApplyBackup(saved);
      expect(fit.fuelRunMinute, 7 * 60);
    });

    test('shows the order with the usual meal times, no snack with a health answer', () {
      fit.saveRace(GoalRace('r', name: '', date: todayDate(), km: 10));
      fit.setFuelRunMinute(18 * 60);
      for (final i in [1, 2, 3]) {
        eat(['roti'], Meal.lunch, i);
      }
      final noon = atClock(todayDate(), 12, 0);
      expect(fit.fuelToday(noon)!.stops.map((s) => s.kind), [FuelKind.meal, FuelKind.snack, FuelKind.run]);
      expect(fit.fuelToday(noon)!.stops.first.minute, 13 * 60 + 15);
      fit.closeSnack();
      expect(fit.fuelToday(noon)!.stops, hasLength(2));
      fit.closeSnack(on: true);
      fit.setPlanSafety(const PlanSafety({HealthFact.diabetes}));
      expect(fit.fuelToday(noon)!.stops, hasLength(2));
      fit.setTracker(Tracker.fasting, true);
      fit.startFast();
      expect(fit.fuelToday(noon), isNull);
    });
  });

  group('the page', () {
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(tester.takeException(), isNull);
    }

    Future<void> open(WidgetTester tester, Size size, double text) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = text;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.goNutritionTab();
      fit.pickMeal(Meal.lunch);
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
    }

    Future<void> tap(WidgetTester tester, Finder f) async {
      await Scrollable.ensureVisible(tester.element(f.first), alignment: 0.4);
      await settle(tester);
      await tester.tap(f.first);
      await settle(tester);
    }

    Future<void> close(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    }

    Future<void> back(WidgetTester tester) async {
      Navigator.of(tester.element(find.byType(BottomSheet).last)).pop();
      await settle(tester);
    }

    Iterable<String> words(WidgetTester tester) =>
        [for (final w in tester.widgetList<Text>(find.byType(Text, skipOffstage: false))) w.data ?? w.textSpan?.toPlainText() ?? ''];

    for (final (size, text) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.3), (Size(393, 852), 1.0)]) {
      final name = '${size.width.round()} at $text';

      testWidgets('the usual lunch: one tap logs it, undo takes it back, $name', (tester) async {
        fit.confirmBody(68);
        eat(['roti', 'dahi'], Meal.lunch, 1);
        eat(['roti', 'dahi'], Meal.lunch, 2);
        await open(tester, size, text);
        expect(find.text(t.plateUsual('lunch')), findsOneWidget);
        expect(find.text(t.plateWhy(2)), findsOneWidget);
        expect(tester.widget<Thali>(find.byType(Thali)).pale, isTrue);
        await tap(tester, find.text(t.plateSame));
        expect(fit.entriesOn(todayDate()).map((e) => e.foodId), ['a:roti', 'a:dahi']);
        expect(tester.widget<Thali>(find.byType(Thali)).pale, isFalse);
        expect(find.text(t.plateSame), findsNothing);
        await tester.tap(find.text(t.undo));
        await settle(tester);
        expect(fit.entriesOn(todayDate()), isEmpty);
        await tap(tester, find.text(t.plateNotToday));
        expect(find.text(t.plateSame), findsNothing);
        expect(find.text(t.plateAsk('lunch')).evaluate().isNotEmpty || find.text(t.nothingLogged).evaluate().isNotEmpty, isTrue);
        await close(tester);
      });

      testWidgets('tapping a food on the plate opens it, +19 opens all, $name', (tester) async {
        fit.confirmBody(68);
        eat([for (final f in FoodLibrary.foods.where((f) => f.item('en').macros.kcal > 0).take(25)) f.item('en').id.substring(2)], Meal.lunch, 0);
        await open(tester, size, text);
        final plate = tester.widget<Thali>(find.byType(Thali));
        expect(plate.foods, hasLength(25));
        plate.onFood!(plate.foods.first);
        await settle(tester);
        expect(find.byType(BottomSheet), findsOneWidget);
        await back(tester);
        plate.onMore!();
        await settle(tester);
        expect(find.text(t.recipeItems(25)), findsWidgets);
        await back(tester);
        await close(tester);
      });

      testWidgets('everything of the old page can still be reached, $name', (tester) async {
        fit.confirmBody(68);
        eat(['roti'], Meal.lunch, 0);
        await open(tester, size, text);
        final seen = <String>{};
        for (final open in [
          find.bySemanticsLabel(t.plateMenu),
          find.bySemanticsLabel(t.mealOptions),
          find.bySemanticsLabel(t.nutritionGoals),
          find.bySemanticsLabel(t.plateEdit('lunch')),
        ]) {
          await tap(tester, open);
          expect(find.byType(BottomSheet), findsOneWidget);
          seen.addAll(words(tester));
          await back(tester);
        }
        await tap(tester, find.text(t.plateMore));
        expect(find.bySemanticsLabel(t.scanRow), findsWidgets);
        await tester.scrollUntilVisible(find.text(t.plateNotIn), 200, scrollable: find.descendant(of: find.byType(CustomScrollView).last, matching: find.byType(Scrollable)).first);
        await tap(tester, find.text(t.plateNotIn));
        seen.addAll(words(tester));
        await back(tester);
        await back(tester);
        seen.addAll(words(tester));
        for (final want in [
          t.nutritionCopyDay, t.trackersTitle, t.plateOnlyCalories, t.plateBrowse, t.memoTitle, t.plateCopyDay, t.newFood, t.dishNew, t.saveAsMeal,
          t.mealClear, t.epTitle, t.favouritesOnly, t.savedMeals, sentenceCase(t.waterLabel), t.prepTitle, t.mealPlansTitle, t.shopTitle,
          t.trackersDetail,
        ]) {
          expect(seen, contains(want));
        }
        for (final id in ['food-log', 'food-meals', 'food-water', 'food-plan']) {
          expect(TourTarget.find(id), isNotNull, reason: id);
        }
        await tap(tester, find.text(t.nutritionToday));
        fit.setNutritionDay(day(-1));
        await settle(tester);
        expect(find.text(t.nutritionYesterday), findsWidgets);
        await close(tester);
      });

      testWidgets('after an eating disorder answer the page has no calories, no "left" and no gram race, $name', (tester) async {
        fit.confirmBody(68);
        fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy, safety: const PlanSafety({HealthFact.eating})));
        eat(['roti', 'dahi'], Meal.lunch, 1);
        eat(['roti', 'dahi'], Meal.lunch, 2);
        eat(['roti'], Meal.lunch, 0);
        fit.setTracker(Tracker.week, false);
        await open(tester, size, text);
        final bad = RegExp(r'kcal|\bkJ\b|\d \w* ?left| of \d+ g');
        expect(words(tester).where(bad.hasMatch), isEmpty);
        expect(find.text(t.plateMealsLogged(1)), findsOneWidget);
        await close(tester);
      });

      testWidgets('a race day shows the order, a tap on a meal shows its plate, $name', (tester) async {
        fit.confirmBody(68);
        for (final i in [1, 2, 3]) {
          eat(['roti', 'dahi'], Meal.lunch, i);
        }
        fit.saveRace(GoalRace('r', name: 'City run', date: todayDate(), km: 10));
        await open(tester, size, text);
        fit.pickedMeal = null;
        fit.notifyListeners();
        await settle(tester);
        expect(find.byType(FuelLine), findsNothing, reason: 'no time is known yet');
        expect(find.text(t.fuelTimeAsk), findsOneWidget);
        fit.setFuelRunMinute(23 * 60 + 45);
        await settle(tester);
        expect(find.byType(FuelLine), findsOneWidget);
        expect(find.byType(Thali), findsNothing);
        await tap(tester, find.bySemanticsLabel(RegExp('^${t.mealLunch}, ')).last);
        expect(find.byType(Thali), findsOneWidget);
        await tap(tester, find.bySemanticsLabel(t.fuelShow));
        expect(find.byType(FuelLine), findsOneWidget);
        await close(tester);
      });
    }
  });
}
