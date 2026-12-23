import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/insights.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/sanity.dart';
import 'package:gymmane/models/shopping.dart';
import 'package:gymmane/models/well_times.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/screens/wellness_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/well_reminders.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/weight_check.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime day(int by) => shiftDays(todayDate(), by);

FoodEntry food(String id, DateTime at, {double kcal = 2000, double protein = 120, Meal meal = Meal.lunch, String name = 'Rice', double grams = 0}) =>
    FoodEntry(id: id, at: at.add(const Duration(hours: 12)), meal: meal, name: name, grams: grams, per: Macros(kcal: kcal, protein: protein));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final f in manifest) {
      final loader = FontLoader(f['family'] as String);
      for (final a in f['fonts'] as List) {
        loader.addFont(rootBundle.load(a['asset'] as String));
      }
      await loader.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.forgetPlanSafety();
    fit.onboarded = true;
    fit.bodyKnown = true;
    fit.gamification = false;
    fit.setLanguage('en');
    WellReminders.instance.enabled = false;
  });

  void reload() {
    final saved = fit.toJson();
    fit.resetAllData();
    expect(fit.tryApplyBackup(saved), isTrue);
  }

  group('goals keep their history', () {
    test('earlier days keep the goal they had, from the first food log', () {
      fit.foodLog.add(food('a', day(-10)));
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000, protein: 100));
      expect(fit.goalHistory.first.from, day(-10));
      final first = fit.goalsFor(day(-5)).kcal;
      expect(first, isNot(2000));
      expect(fit.goalsFor(todayDate()).kcal, 2000);
      expect(fit.goalsFor(day(1)).kcal, 2000);
      reload();
      expect(fit.goalsFor(day(-5)).kcal, first);
      expect(fit.goalsFor(todayDate()).kcal, 2000);
    });

    test('two changes on one day replace each other', () {
      fit.foodLog.add(food('a', day(-3)));
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000));
      fit.setNutritionGoals(const NutritionGoals(kcal: 2500));
      expect(fit.goalHistory.length, 2);
      expect(fit.goalHistory.last.goals.kcal, 2500);
    });

    test('rest day goals are kept too, water stays live', () {
      fit.foodLog.add(food('a', day(-3)));
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000));
      fit.splitRestGoals(true);
      expect(fit.goalsFor(day(1)).kcal, 1700);
      expect(fit.goalsFor(day(-2)).kcal, isNot(1700));
      final water = fit.activeGoals.waterMl;
      fit.setNutritionGoals(fit.activeGoals.copyWith(waterMl: water + 250));
      expect(fit.goalsFor(day(-2)).waterMl, water + 250);
    });
  });

  group('what we noticed', () {
    List<FoodDay> days({double train = 1500, double rest = 2200, double protein = 60}) => [
          for (var i = 1; i <= 10; i++)
            FoodDay(day(-i), kcal: i <= 4 ? train : rest, protein: protein, kcalGoal: 2200, proteinGoal: 120, training: i <= 4),
        ];

    test('food rules and their switches', () {
      List<InsightKind> kinds({bool food = true, bool calories = true, bool protein = true}) =>
          [for (final i in buildInsights(today: todayDate(), days: days(), foodRules: food, calorieRules: calories, proteinRule: protein)) i.kind];
      expect(kinds(), containsAll([InsightKind.trainingFood, InsightKind.protein]));
      expect(kinds(food: false), isEmpty);
      expect(kinds(protein: false), isNot(contains(InsightKind.protein)));
      expect(kinds(calories: false), isNot(contains(InsightKind.trainingFood)));
    });

    test('days under half the goal are left out', () {
      final list = buildInsights(today: todayDate(), days: [
        for (var i = 1; i <= 10; i++)
          FoodDay(day(-i), kcal: 500, protein: 10, kcalGoal: 2200, proteinGoal: 120, training: i <= 4),
      ]);
      expect(list, isEmpty);
    });

    test('lifts, sets, weekends and missing days', () {
      List<({DateTime date, double value})> series(List<double> v, {int step = 4}) =>
          [for (var i = 0; i < v.length; i++) (date: day(-(v.length - 1 - i) * step), value: v[i])];
      final list = buildInsights(
        today: todayDate(),
        lifts: [LiftDays('up', series([50, 52, 60], step: 7)), LiftDays('flat', series([80, 70, 70, 70, 70])), LiftDays('longer', series([90, 70, 70, 70, 70, 70]))],
        weeks: [20, 30, 40, 50],
        logged: {for (var i = 1; i <= 6; i++) day(-i), day(-20)},
      );
      expect(list.map((i) => i.kind), [InsightKind.best, InsightKind.stalled, InsightKind.volume, InsightKind.logging]);
      expect(list[1].exerciseId, 'longer');
      expect(list[2].values, [50, 40, 30, 20]);
      expect(list.length, lessThanOrEqualTo(5));
    });

    test('a weekend gap needs two of each', () {
      final list = buildInsights(today: todayDate(), days: [
        for (var i = 1; i <= 14; i++)
          FoodDay(day(-i), kcal: day(-i).weekday >= 6 ? 2600 : 2000, protein: 120, kcalGoal: 2200, proteinGoal: 120),
      ]);
      expect(list.single.kind, InsightKind.weekend);
    });

    test('dismissed for 14 days, and hidden for safety answers', () {
      for (var i = 1; i <= 8; i++) {
        fit.foodLog.add(food('f$i', day(-i), protein: 20));
      }
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000, protein: 140));
      fit.goalHistory.clear();
      expect(fit.insights.map((i) => i.kind), contains(InsightKind.protein));
      fit.dismissInsight('protein');
      expect(fit.insights.map((i) => i.kind), isNot(contains(InsightKind.protein)));
      reload();
      expect(fit.dismissedInsights.keys, contains('protein'));
      fit.dismissedInsights['protein'] = day(-14);
      expect(fit.insights.map((i) => i.kind), contains(InsightKind.protein));
      fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
      expect(fit.insights, isEmpty);
    });
  });

  group('water reminder', () {
    final noon = DateTime(2026, 6, 15, 12);

    test('two hours after the last drink, never at night', () {
      final at = waterTimes(noon, lastSip: noon.subtract(const Duration(minutes: 30)));
      expect(at.first, noon.add(const Duration(minutes: 90)));
      expect(at.every((d) => d.hour >= 8 && d.hour < 22), isTrue);
      expect(at.length, lessThanOrEqualTo(WellReminders.waterSlots - 1));
      expect(waterTimes(DateTime(2026, 6, 15, 23)).first, DateTime(2026, 6, 16, 10));
      expect(waterTimes(noon, goalMet: true).first, DateTime(2026, 6, 16, 10));
      expect(waterTimes(noon, snoozedUntil: DateTime(2026, 6, 15, 13)).first, DateTime(2026, 6, 15, 13));
    });

    test('off by default, quiet while fasting, not for heart or kidney', () {
      final now = DateTime.now();
      expect(fit.waterReminderOn, isFalse);
      expect(fit.waterNotes(now), isEmpty);
      fit.setWaterReminder(true);
      expect(fit.waterNotes(now), isNotEmpty);
      reload();
      expect(fit.waterReminderOn, isTrue);
      fit.setRamadan(true);
      expect(fit.waterNotes(now), isEmpty);
      fit.setRamadan(false);
      fit.setPlanSafety(const PlanSafety({HealthFact.kidney}));
      expect(fit.waterReminderOffered, isFalse);
      expect(fit.waterNotes(now), isEmpty);
    });

    test('a glass added from the notification counts and can be undone', () {
      fit.addWaterAt(DateTime.now());
      expect(fit.waterOn(todayDate()), 250);
      expect(fit.undoWater(), isTrue);
      expect(fit.waterOn(todayDate()), 0);
    });

    test('a tap with the app closed is picked up on open', () async {
      WellReminders.instance.onWaterAdd = fit.addWaterAt;
      await WellReminders.instance.actAlone(kWaterAdd, '{"k":"water","ml":0,"goal":2000,"tpl":"{a} of {b} ml."}', DateTime.now());
      await WellReminders.instance.takePending();
      expect(fit.waterOn(todayDate()), 250);
    });
  });

  group('sleep', () {
    test('average, missed, bedtime and how regular', () {
      final beds = [DateTime(2026, 1, 1, 23, 50), DateTime(2026, 1, 3, 0, 10), DateTime(2026, 1, 4, 0, 0)];
      final g = sleepGlance(hours: [7, 8.5, 6], beds: beds, goalMin: 480)!;
      expect(g.average, closeTo(7.17, 0.01));
      expect(g.missed, 3);
      expect(g.bedtime, 0);
      expect(g.regularity, Regularity.very);
      expect(sleepGlance(hours: [7, 7], beds: beds.take(2).toList(), goalMin: 480)!.bedtime, isNull);
    });

    test('bedtime suggestion and tags survive a backup', () {
      expect(suggestedBedMinute(7 * 60, 8 * 60), 22 * 60 + 45);
      final wake = todayDate().add(const Duration(hours: 7));
      final own = fit.addSleepTag('Coffee');
      expect(fit.saveSleep(bed: wake.subtract(const Duration(hours: 8)), wake: wake, tags: ['snoring', own]), isTrue);
      fit.setBedReminder(true);
      expect(fit.bedMinute, 22 * 60 + 45);
      expect(fit.bedNotes(DateTime.now()).first.body, contains('7:00'));
      reload();
      expect(fit.sleepLog.single.tags, ['snoring', 'Coffee']);
      expect(fit.ownSleepTags, ['Coffee']);
      expect(fit.bedReminderOn, isTrue);
    });
  });

  group('shopping list', () {
    test('adds the same food together and breaks dishes into ingredients', () {
      final rice = food('1', day(0), name: 'Rice', grams: 100);
      final lines = shoppingLines([rice, rice.copyWith(servings: 2), food('2', day(0), name: 'Dal dish').copyWith(foodId: 'dish')],
          partsOf: (e) => e.foodId == 'dish' ? (items: [rice], grams: 100.0) : null, catOf: (_) => null);
      expect(lines.single.name, 'Rice');
      expect(lines.single.grams, 400);
      expect(pastedLines('- milk\n\n2) eggs\n[ ] bread\n2 kg atta'), ['milk', 'eggs', 'bread', '2 kg atta']);
    });

    test('skips logged meals, ticks, clears and restores', () {
      final plan = fit.saveMealPlan(
          MealPlan(id: '', name: 'P', items: [food('p', day(0), name: 'Oats', grams: 50, meal: Meal.breakfast)]),
          {1, 2, 3, 4, 5, 6, 7});
      expect(plan, isNotNull);
      expect(fit.shopFromPlan.single.line.grams, 350);
      fit.foodLog.add(food('logged', day(0), meal: Meal.breakfast, name: 'Oats'));
      expect(fit.shopFromPlan.single.line.grams, 300);
      expect(fit.addShopItems('milk\neggs\nMilk'), 2);
      fit.toggleShopOwn(fit.shopOwn.first.id);
      expect(fit.shopMine.last.text, 'milk');
      fit.toggleShopPlan('oats');
      reload();
      expect(fit.shopFromPlan.single.done, isTrue);
      final before = fit.clearShopTicked();
      expect(fit.shopFromPlan, isEmpty);
      expect(fit.shopOwn.single.text, 'eggs');
      fit.restoreShop(before);
      expect(fit.shopOwn.length, 2);
      expect(fit.shopFromPlan.single.done, isTrue);
    });
  });

  group('wrong numbers', () {
    test('only asks when the other unit makes sense', () {
      expect(unitSlipKg(165, 170, lb: false), closeTo(74.8, 0.1));
      expect(unitSlipKg(75 * kKgPerLb, 170, lb: true), closeTo(75, 0.1));
      expect(unitSlipKg(75, 170, lb: false), isNull);
      expect(unitSlipKg(20, 170, lb: false), isNull);
      expect(bigJump(90, 75), isTrue);
      expect(bigJump(80, 75), isFalse);
    });

    testWidgets('a far weigh-in asks, and a confirmed value is remembered', (tester) async {
      fit.updateProfile(heightDelta: 170 - fit.profile.heightCm);
      fit.addBodyweight(70);
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      final context = tester.element(find.byType(Scaffold).first);
      var result = checkedWeight(context, 90, weighIn: true);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tap(find.text(t.wrongKeep));
      await tester.pump(const Duration(milliseconds: 600));
      expect(await result, 90);
      expect(await checkedWeight(context, 90, weighIn: true), 90);
      result = checkedWeight(context, 110, weighIn: true);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tap(find.text(t.wrongFix));
      await tester.pump(const Duration(milliseconds: 600));
      expect(await result, isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  });

  group('meal photo, note and time', () {
    test('a photo counts as logged, moves, clears and survives a backup', () async {
      fit.saveMemo(todayDate(), Meal.lunch, photo: 'meal.jpg', note: ' canteen ', minute: 780);
      expect(fit.foodLoggedDays, contains(todayDate()));
      expect(fit.entriesOn(todayDate()), isEmpty);
      reload();
      expect(fit.memoOn(todayDate(), Meal.lunch)!.note, 'canteen');
      fit.moveMeal(Meal.lunch, Meal.dinner);
      expect(fit.memoOn(todayDate(), Meal.dinner)!.photo, 'meal.jpg');
      final gone = await fit.removeMemo(todayDate(), Meal.dinner);
      expect(fit.mealMemos, isEmpty);
      await fit.restoreMemo(gone!);
      expect(fit.mealMemos.length, 1);
    });
  });

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('screens fit at ${size.width.toInt()} with large text', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      for (var i = 1; i <= 8; i++) {
        fit.foodLog.add(food('f$i', day(-i), protein: 20));
        final wake = day(-i).add(const Duration(hours: 7));
        fit.saveSleep(bed: wake.subtract(const Duration(hours: 7)), wake: wake, tags: const ['snoring', 'screen']);
      }
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000, protein: 140));
      fit.setWaterReminder(true);
      fit.setBedReminder(true);
      fit.saveMemo(todayDate(), fit.openMeal, note: 'A long note about lunch at the office canteen today', minute: 780);
      fit.addShopItems('A very long shopping line with basmati rice and toor dal for the week');
      fit.saveMealPlan(
          MealPlan(id: '', name: 'P', items: [food('p', day(0), name: 'Rolled oats with milk', grams: 50, meal: Meal.breakfast)]),
          {1, 2, 3, 4, 5, 6, 7});
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));

      Future<void> settle() async {
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
      }

      Future<void> closeSheet() async {
        Navigator.of(tester.element(find.byType(BottomSheet).last)).pop();
        await settle();
      }

      fit.goNutrition();
      await settle();
      await tester.scrollUntilVisible(find.text(t.insProteinTitle), 100, scrollable: find.byType(Scrollable).first);
      await settle();
      for (final what in [t.memoLogged, t.shopTitle, t.prepTitle.toUpperCase()]) {
        final found = find.text(what, skipOffstage: false);
        for (var i = 0; i < 60 && found.evaluate().isEmpty; i++) {
          await tester.drag(find.byType(Scrollable).first, const Offset(0, -250));
          await tester.pump(const Duration(milliseconds: 300));
          expect(tester.takeException(), isNull);
        }
      }
      BuildContext at() => tester.element(find.byType(NutritionScreen));
      for (final open in <void Function()>[
        () => showInsightsSheet(at()),
        () => showWaterSheet(at()),
        () => showShoppingSheet(at()),
        () => showMemoSheet(at(), Meal.lunch),
      ]) {
        open();
        await settle();
        await closeSheet();
      }
      fit.goWellness();
      await settle();
      final list = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(find.text(t.glanceHow), 200, scrollable: list);
      await settle();
      showSleepSheet(tester.element(find.byType(WellnessScreen)));
      await settle();
      await closeSheet();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  }
}
