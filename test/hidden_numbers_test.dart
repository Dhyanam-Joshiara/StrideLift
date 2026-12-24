import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/nutrition_widgets.dart';
import 'package:gymmane/services/report_content.dart';
import 'package:gymmane/models/report_doc.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/report_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

const eating = PlanSafety({HealthFact.eating});
final _energy = RegExp(r'kcal|\bkJ\b|613|\b1,?226\b|\b306\b|\b307\b', caseSensitive: false);
final _weight = RegExp(r'\b68[.,]4\b');

FoodItem food(String slug) => FoodLibrary.byId('a:$slug')!.item('en');

void answer(PlanSafety safety, {bool hide = false, PlanGoal goal = PlanGoal.healthy}) {
  fit.confirmBody(68.4);
  final input = fit.planInput(goal: goal, safety: safety);
  fit.useEnergyPlan(input, option: input.habitsOnly ? null : input.options.first, hideNumbers: hide);
}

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

  group('one answer for the whole app', () {
    test('the plan hides calories and weight, and brings them back', () {
      fit.setTracker(Tracker.week, false);
      answer(eating, hide: true);
      expect((fit.showEnergy, fit.showWeight, fit.showFoodGoals, fit.eatingCare), (false, false, false, true));
      expect(fit.energyText(500), '');
      expect(fit.goalsFor(todayDate()).protein, 0);
      expect(fit.kcalBudgetOn(todayDate()), 0);
      final saved = fit.toJson();
      fit.tryApplyBackup(saved);
      expect((fit.showEnergy, fit.showWeight), (false, false));
      answer(const PlanSafety({}));
      expect((fit.showEnergy, fit.showWeight, fit.showFoodGoals, fit.eatingCare), (true, true, true, false));
      expect(fit.trackerOn(Tracker.week), isFalse, reason: 'it was off before the plan');
      expect(fit.goalsFor(todayDate()).protein, greaterThan(0));
    });

    test('people who answered with an older version get them back too', () {
      answer(eating, hide: true);
      fit.hiddenByPlan.clear();
      expect(fit.showWeight, isFalse);
      answer(const PlanSafety({}));
      expect((fit.showEnergy, fit.showWeight, fit.trackerOn(Tracker.week)), (true, true, true));
    });

    test('a restored backup without the private answer stays careful', () {
      answer(eating, hide: true);
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.planSafety, isNull);
      expect((fit.eatingCare, fit.showEnergy, fit.showWeight, fit.mayFast), (true, false, false, false));
    });

    test('switching off the weight card on Food leaves weight on Home', () {
      fit.setTracker(Tracker.weight, false);
      expect(fit.showWeight, isTrue);
    });

    test('a food without numbers can be logged by name', () {
      expect(fit.logQuick('Samosa', Macros.zero), isNull);
      fit.setTracker(Tracker.calories, false);
      expect(fit.logQuick('Samosa', Macros.zero)?.name, 'Samosa');
      expect(fit.logQuick('', Macros.zero), isNull);
    });

    test('medals for food targets and weighing rest, earned ones stay', () {
      fit.awards[AwardId.protein7.name] = DateTime.now();
      answer(eating, hide: true);
      expect(fit.awardShown(AwardId.protein7), isTrue);
      expect(fit.awardShown(AwardId.protein30), isFalse);
      expect(fit.awardShown(AwardId.weighWeeks12), isFalse);
      expect(fit.closestAwards(200), isNot(contains(AwardId.protein30)));
      expect(fit.closestAwards(200), isNot(contains(AwardId.weighWeeks12)));
    });
  });

  group('fasting', () {
    test('a running fast stops kindly and none can start', () {
      fit.setTracker(Tracker.fasting, true);
      fit.startFast(at: DateTime.now().subtract(const Duration(hours: 9)));
      expect(fit.fasting, isTrue);
      answer(eating, hide: true);
      expect(fit.fasting, isFalse);
      expect(fit.fasts.single.length.inHours, 9);
      fit.startFast();
      expect(fit.fasting, isFalse);
      answer(const PlanSafety({}));
      fit.startFast();
      expect(fit.fasting, isTrue);
      expect(fit.fasts, hasLength(1));
    });

    test('a fast that was left running by an older version ends when the app opens', () {
      fit.setTracker(Tracker.fasting, true);
      fit.startFast(at: DateTime.now().subtract(const Duration(hours: 3)));
      final saved = fit.toJson();
      fit.setPlanSafety(eating);
      fit.tryApplyBackup(saved);
      fit.setPlanSafety(eating);
      expect(fit.fasting, isFalse);
    });
  });

  List<String> words(WidgetTester tester) {
    final out = <String>[];
    void look(Element e) {
      final w = e.widget;
      if (w is RichText) out.add(w.text.toPlainText());
      if (w is EditableText) out.add(w.controller.text);
      if (w is Semantics && w.properties.label != null) out.add(w.properties.label!);
      if (w is Tooltip) out.add(w.message ?? '');
      e.visitChildren(look);
    }

    WidgetsBinding.instance.rootElement!.visitChildren(look);
    return out;
  }

  void seed() {
    final own = fit.saveFood(name: 'Test bowl', grams: 0, macros: const Macros(kcal: 613, protein: 21, carbs: 70, fat: 19));
    fit.toggleFavoriteFood(own.id);
    final dish = fit.saveRecipe('Test dish', [fit.entryFor(own)], servings: 1)!;
    for (var i = 1; i < 9; i++) {
      fit.setNutritionDay(shiftDays(todayDate(), -i));
      fit.logFood(own, meal: Meal.lunch);
      fit.logRecipe(dish, meal: Meal.dinner);
    }
    fit.setNutritionDay(todayDate());
    fit.logFood(own, meal: Meal.lunch);
    fit.logRecipe(dish, meal: Meal.lunch);
    fit.pickMeal(Meal.lunch);
    fit.addBodyweight(68.4);
    fit.saveBatch(name: 'Test pot', items: [fit.entryFor(food('rice'), servings: 5)]);
    fit.saveMealPlan(
        MealPlan(id: '', name: 'Test plan', items: [for (final e in fit.entriesOn(todayDate())) e]), {todayDate().weekday});
    fit.logActivity('outdoor-run', end: DateTime.now().subtract(const Duration(hours: 1)), sec: 2400, km: 7.4);
    for (final x in Tracker.values) {
      if (!const {Tracker.calories, Tracker.weight, Tracker.week}.contains(x)) fit.setTracker(x, true);
    }
  }

  Future<void> walk(WidgetTester tester, {required bool weight}) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));

    final leaks = <String>{};
    Future<void> look(String page) async {
      void check() {
        for (final w in words(tester)) {
          if (_energy.hasMatch(w)) leaks.add('$page: $w');
          if (weight && _weight.hasMatch(w)) leaks.add('$page: $w');
        }
      }

      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
      check();
      final views = [
        for (final e in find.byType(Scrollable).evaluate()) (e as StatefulElement).state as ScrollableState,
      ];
      for (final s in views) {
        if (!s.mounted || s.axisDirection != AxisDirection.down || s.position.maxScrollExtent <= 0) continue;
        for (var i = 0; i < 12 && s.mounted && s.position.pixels < s.position.maxScrollExtent; i++) {
          s.position.jumpTo((s.position.pixels + 500).clamp(0, s.position.maxScrollExtent));
          await tester.pump(const Duration(milliseconds: 200));
          check();
        }
      }
    }

    BuildContext page() => tester.element(find.byType(Scaffold).first);
    Future<void> sheet(String name, void Function(BuildContext c) open) async {
      open(page());
      await look(name);
      Navigator.of(page()).popUntil((r) => r.isFirst);
      await tester.pump(const Duration(milliseconds: 900));
    }

    final own = fit.foods.single;
    fit.goHome();
    await look('home');
    await sheet('add', (c) => showAddSheet(c));
    await sheet('day', (c) => showDaySheet(c, todayDate()));
    fit.goNutritionTab();
    await look('food');
    await sheet('log', (c) => showLogFoodSheet(c, own, Meal.lunch, more: true));
    await sheet('log library', (c) => showLogFoodSheet(c, food('roti'), Meal.lunch, more: true));
    await sheet('entry', (c) => showEntrySheet(c, fit.entriesOn(todayDate()).first));
    await sheet('dish entry', (c) => showEntrySheet(c, fit.entriesOn(todayDate()).last));
    await sheet('entry values', (c) => showEntryValuesSheet(c, fit.entriesOn(todayDate()).first));
    await sheet('own dish', (c) => showRecipeSheet(c, fit.recipes.single, Meal.lunch));
    await sheet('dish editor', (c) => showDishEditor(c, recipe: fit.recipes.single));
    await sheet('saved meals', (c) => showSavedMealsSheet(c));
    await sheet('favourites', (c) => showFavoritesSheet(c));
    await sheet('search', (c) => showAddFoodSheet(c, Meal.lunch));
    await sheet('quick add', (c) => showQuickAddSheet(c, Meal.lunch));
    await sheet('new food', (c) => showFoodEditor(c));
    await sheet('edit food', (c) => showFoodEditor(c, food: own));
    await sheet('meal menu', (c) => showMealMenu(c, Meal.lunch, fit.entriesOn(todayDate())));
    await sheet('week', (c) => showWeekSheet(c));
    await sheet('goals', (c) => showGoalsSheet(c));
    await sheet('customize', (c) => showTrackersSheet(c));
    await sheet('plan', (c) => showMealPlanSheet(c, fit.mealPlans.single.id));
    await sheet('pot', (c) => showBatchLogSheet(c, fit.batches.single, Meal.lunch));
    await sheet('pot editor', (c) => showBatchEditor(c, batch: fit.batches.single));
    await sheet('shopping', (c) => showShoppingSheet(c));
    await sheet('shake', (c) => showShakePicker(c));
    await sheet('report', (c) => showReportSheet(c));
    fit.goProgress();
    await look('progress');
    fit.goSettings();
    await look('profile');
    if (fit.energyPlan != null) {
      fit.goPlan();
      await look('my plan');
    }
    expect(leaks, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  }

  void texts({required bool weight}) {
    final range = fit.rangeReport(shiftDays(todayDate(), -8), todayDate());
    final all = [
      dayMarkdown(todayDate(), full: true),
      for (final k in ReportKind.values) reportMarkdown(reportBlocks(range, k)),
      fit.reportNutritionCsv(range).split('\n').first,
      for (final i in fit.insights) insightText(i).body,
    ];
    for (final x in all) {
      expect(_energy.hasMatch(x), isFalse, reason: x);
      if (weight) expect(_weight.hasMatch(x), isFalse, reason: x);
    }
  }

  testWidgets('no calories and no weight anywhere after the eating disorder answer', (tester) async {
    seed();
    answer(eating, hide: true);
    texts(weight: true);
    await walk(tester, weight: true);
  });

  testWidgets('no calories anywhere after switching them off in Customize', (tester) async {
    seed();
    answer(const PlanSafety({}));
    fit.setTracker(Tracker.calories, false);
    fit.setTracker(Tracker.week, true);
    texts(weight: false);
    await walk(tester, weight: false);
  });

  testWidgets('the test would notice a number', (tester) async {
    seed();
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    fit.goNutritionTab();
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 2));
    expect(words(tester).where(_energy.hasMatch), isNotEmpty);
    expect(NutritionWidgets.signature().contains('true'), isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  });

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('fasting rests with a warm sentence, or asks about the doctor, ${size.width.toInt()}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.setTracker(Tracker.fasting, true);
      fit.confirmBody(60);
      fit.setPlanSafety(const PlanSafety({HealthFact.diabetes}));
      fit.goNutritionTab();
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      final list = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
      Future<void> seek(Finder f) async {
        for (var i = 0; i < 60 && f.hitTestable().evaluate().isEmpty; i++) {
          list.jumpTo((list.pixels + 60).clamp(0, list.maxScrollExtent));
          await tester.pump(const Duration(milliseconds: 50));
        }
        list.jumpTo((list.pixels + 120).clamp(0, list.maxScrollExtent));
        await tester.pump(const Duration(milliseconds: 200));
      }

      await seek(find.text(t.fastStart));
      expect(find.text(t.fastAskDiabetes), findsOneWidget);
      await tester.tap(find.text(t.fastStart));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text(t.fastAskTitle), findsOneWidget);
      expect(fit.fasting, isFalse);
      await tester.tap(find.text(t.fastAskYes));
      await tester.pump(const Duration(milliseconds: 600));
      expect(fit.fasting, isTrue);
      fit.setPlanSafety(eating);
      await tester.pump(const Duration(milliseconds: 600));
      expect(fit.fasting, isFalse);
      expect(find.text(t.fastCareTitle), findsOneWidget);
      expect(find.text(t.fastStart), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    });
  }
}
