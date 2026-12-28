import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/seasoning.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

FoodItem food(String slug) => FoodLibrary.byId('a:$slug')!.item('en');

FoodEntry part(String slug, double grams) => fit.entryFor(food(slug), servings: grams / 100);

Recipe saveDal({int servings = 4}) => fit.saveRecipe('My dal tadka',
    [part('toor-dal', 200), part('ghee', 15), part('salt', 6), part('turmeric', 3)],
    servings: servings)!;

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

  group('one row for a dish', () {
    test('one serving of a pot for four is a quarter', () {
      final r = saveDal();
      final added = fit.logRecipe(r, meal: Meal.lunch);
      final e = added.single;
      expect(fit.foodLog, hasLength(1));
      expect((e.name, e.foodId, e.servings, e.parts.length), ('My dal tadka', r.id, 1, 4));
      expect(e.total.kcal, closeTo(r.total.kcal / 4, 0.01));
      expect(fit.totalOn(todayDate()).sodium, closeTo(r.total.sodium / 4, 0.01));
      expect(fit.servingLabel(e), '1 serving');
      fit.updateEntry(e.id, servings: 2);
      expect(fit.totalOn(todayDate()).kcal, closeTo(r.total.kcal / 2, 0.01));
      expect(fit.servingLabel(fit.foodLog.single), '2 servings');
      expect(fit.foodLog.single.leaves.first.totalGrams, closeTo(100, 0.01));
    });

    test('a saved dish without servings means one', () {
      final old = saveDal(servings: 1).toJson();
      expect(old.containsKey('sv'), isFalse);
      final r = Recipe.fromJson(old);
      expect(r.servings, 1);
      expect(fit.logRecipe(r).single.total.kcal, closeTo(r.total.kcal, 0.01));
    });

    test('it survives a backup, and an older app still reads the numbers', () {
      final e = fit.logRecipe(saveDal(), meal: Meal.dinner).single;
      final kcal = fit.totalOn(todayDate()).kcal;
      final saved = fit.toJson();
      final row = jsonDecode(jsonEncode(e.toJson())) as Map<String, dynamic>;
      expect((row['n'], row['ml']), ('My dal tadka', 'dinner'));
      expect(Macros.fromJson((row['m'] as Map).cast()).kcal, closeTo(kcal, 0.01));
      expect((row['i'] as List).first as Map, isNot(contains('id')));
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.recipes.single.servings, 4);
      expect(fit.foodLog.single.parts, hasLength(4));
      expect(fit.totalOn(todayDate()).kcal, closeTo(kcal, 0.01));
    });

    test('rows logged the old way stay as they are', () {
      for (final p in saveDal().items) {
        fit.foodLog.add(p.copyWith(id: 'old-${p.name}'));
      }
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.foodLog, hasLength(4));
      expect(fit.foodLog.every((e) => !e.isDish), isTrue);
    });

    test('copy, move, clear and undo keep the dish whole', () {
      fit.logRecipe(saveDal(), meal: Meal.lunch);
      final kcal = fit.totalOn(todayDate()).kcal;
      expect(fit.repeatEntry(fit.foodLog.single)!.parts, hasLength(4));
      expect(fit.totalOn(todayDate()).kcal, closeTo(kcal * 2, 0.01));
      final gone = fit.clearMeal(Meal.lunch);
      expect(gone, hasLength(2));
      fit.restoreEntries(gone);
      expect(fit.foodLog.every((e) => e.parts.length == 4), isTrue);
      final lunch = fit.saveRecipe('Lunch', fit.entriesOn(todayDate()))!;
      expect(lunch.total.kcal, closeTo(kcal * 2, 0.01));
      expect(fit.logRecipe(lunch).single.leaves, hasLength(8));
    });

    test('meal prep loses only what was in the serving', () {
      final batch = fit.saveBatch(name: 'Rice pot', items: [part('steamed-rice', 1000)])!;
      final taken = fit.logFromBatch(batch, 200)!;
      final r = fit.saveRecipe('Bowl', [taken], servings: 2)!;
      fit.removeEntry(taken.id);
      expect(fit.batchById(batch.id)!.leftGrams, closeTo(1000, 0.01));
      final e = fit.logRecipe(r).single;
      expect(fit.batchById(batch.id)!.leftGrams, closeTo(900, 0.01));
      fit.updateEntry(e.id, servings: 3);
      expect(fit.batchById(batch.id)!.leftGrams, closeTo(700, 0.01));
      fit.removeEntry(e.id);
      expect(fit.batchById(batch.id)!.leftGrams, closeTo(1000, 0.01));
    });

    test('a planned dish becomes its ingredients on the shopping list', () {
      final plan = MealPlan(id: '', name: 'Week', items: [fit.dishEntry(saveDal(), servings: 2, meal: Meal.lunch)]);
      fit.saveMealPlan(plan, {todayDate().weekday});
      final lines = {for (final r in fit.shopFromPlan) r.line.name: r.line};
      expect(lines.keys, containsAll(['Toor Dal', 'Ghee', 'Salt', 'Turmeric']));
      expect(lines['Toor Dal']!.grams, closeTo(100, 0.01));
      expect(lines['Toor Dal']!.cat, FoodCat.legume);
      final text = fit.exportMealPlansJson(fit.mealPlans);
      fit.recipes.clear();
      expect(fit.importMealPlans(text), 1);
      final back = fit.mealPlans.last.items.single;
      expect((back.name, back.parts.length, back.servings), ('My dal tadka', 4, 2));
      expect(back.total.kcal, closeTo(plan.total.kcal, 0.01));
    });

    test('Health Connect gets one record with the whole sum', () {
      final e = fit.logRecipe(saveDal()).single;
      final record = NutritionState.hcFoodRecord(e);
      expect(record['name'], 'My dal tadka');
      expect(record['kcal'], closeTo(e.total.kcal, 0.01));
      expect(record['sodium'], closeTo(e.total.sodium, 0.01));
    });

    test('the quick strip has the dish, not salt and turmeric', () {
      fit.logRecipe(saveDal());
      fit.logFood(food('salt'), servings: 0.06);
      fit.logFood(food('turmeric'), servings: 0.03);
      fit.logFood(food('banana'));
      expect([for (final f in fit.recentLibraryFoods) f.name], ['Banana']);
      expect([for (final r in fit.recentDishes) r.name], ['My dal tadka']);
    });
  });

  group('spoons', () {
    test('salt starts at a quarter, strong spices at a pinch, powders at a half', () {
      List<double> taps(String slug, int n) {
        var now = 0.0;
        return [for (var i = 0; i < n; i++) now = nextSeasoning(food(slug), now)];
      }

      expect(taps('salt', 5), [0.25, 0.5, 0.75, 1, 1.5]);
      expect(taps('cayenne-pepper', 3), [0.125, 0.25, 0.5]);
      expect(taps('turmeric', 3), [0.5, 1, 1.5]);
      expect(taps('ginger-garlic-paste', 2), [1, 1.5]);
      expect(taps('hing', 2), [1, 2]);
      expect(taps('green-chili', 2), [1, 2]);
      for (final slug in kSeasonings) {
        expect(FoodLibrary.byId('a:$slug')?.portion, isNotNull, reason: slug);
      }
    });

    test('oils and ghee are counted in teaspoons', () {
      for (final f in FoodLibrary.inCat(FoodCat.oil)) {
        expect(isSpooned(f.item('en')), isTrue, reason: f.slug);
        expect(f.portionGrams, inInclusiveRange(4, 5), reason: f.slug);
      }
      expect(isSpooned(food('ghee')), isTrue);
      expect(spoonCount(food('ghee'), 2), '2 tsp');
      expect(spoonCount(food('ghee'), 3), '1 tbsp');
      expect(spoonCount(food('ghee'), 4.5), '1½ tbsp');
      expect(spoonCount(food('salt'), 0.25), '¼ tsp');
    });
  });

  Future<void> open(WidgetTester tester, Size size, void Function(BuildContext) show, {double scale = 1.3}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    fit.goNutritionTab();
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    show(tester.element(find.byType(Scaffold).first));
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    final name = '${size.width.toInt()}x${size.height.toInt()}';

    testWidgets('servings are asked near the top and saved, $name', (tester) async {
      await open(tester, size, (c) => showDishEditor(c, recipe: saveDal(servings: 1)));
      expect(tester.takeException(), isNull);
      expect(find.text(t.dishMakes).hitTestable(), findsOneWidget);
      final salt = find.text(t.dishSodium('2,360'), skipOffstage: false);
      final page = find.byType(Scrollable).evaluate().map((e) => (e as StatefulElement).state as ScrollableState).lastWhere((s) => s.position.maxScrollExtent > 0 && s.axisDirection == AxisDirection.down).position;
      for (var i = 0; i < 12 && salt.evaluate().isEmpty; i++) {
        page.jumpTo((page.pixels + 80).clamp(0, page.maxScrollExtent));
        await tester.pump();
      }
      expect(salt, findsOneWidget);
      page.jumpTo(0);
      await tester.pump();
      final more = find.descendant(
          of: find.ancestor(of: find.text(t.dishMakes), matching: find.byType(Row)), matching: find.byType(RoundAction));
      for (var i = 0; i < 3; i++) {
        await tester.tap(more.last);
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(find.textContaining('The daily guideline', skipOffstage: false), findsNothing);
      await tester.tap(find.text(t.dishSave));
      await tester.pump(const Duration(milliseconds: 600));
      expect(fit.recipes.single.servings, 4);
      expect(tester.takeException(), isNull);
      await leave(tester);
    });

    testWidgets('one serving is logged as one row that opens, $name', (tester) async {
      late BuildContext host;
      await open(tester, size, (c) {
        host = c;
        showPlateSheet(c, Meal.lunch, recipe: saveDal());
      });
      expect(tester.takeException(), isNull);
      expect(find.text('1 serving').hitTestable(), findsOneWidget);
      await tester.tap(find.textContaining(RegExp('^Log lunch')));
      await tester.pump(const Duration(milliseconds: 800));
      expect(fit.foodLog.single.servings, 1);
      showEntrySheet(host, fit.foodLog.single);
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
      for (final n in ['Toor Dal, uncooked', 'Ghee', 'Salt', 'Turmeric']) {
        expect(find.text(n, skipOffstage: false), findsWidgets, reason: n);
      }
      expect(tester.takeException(), isNull);
      await leave(tester);
    });

    testWidgets('oil has teaspoons first, then tablespoons, $name', (tester) async {
      await open(tester, size, (c) => showLogFoodSheet(c, food('mustard-oil'), Meal.lunch));
      expect(find.text('1 tsp'), findsOneWidget);
      await tester.tap(find.text(t.spoonTable));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('1 tbsp'), findsOneWidget);
      await tester.tap(find.byType(PrimaryButton).last);
      await tester.pump(const Duration(milliseconds: 800));
      expect(fit.foodLog.single.totalGrams, closeTo(14.1, 0.01));
      expect(tester.takeException(), isNull);
      await leave(tester);
    });
  }
}
