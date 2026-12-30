import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/fast_day.dart';
import 'package:gymmane/models/meal_line.dart';
import 'package:gymmane/models/meal_plate.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/look/thali.dart';
import 'package:gymmane/widgets/ui_kit.dart' show PrimaryButton, titleCase;
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

FoodItem food(String slug) => FoodLibrary.byId('a:$slug')!.item('en');

FoodEntry part(String slug, double grams) => fit.entryFor(food(slug), servings: grams / food(slug).grams);

Recipe lunch({int servings = 1}) => fit.saveRecipe(
    'My lunch', [part('roti', 80), part('plain-dal', 150), part('dahi', 150)], servings: servings)!;

List<(String, double)> amounts(Iterable<FoodEntry> all) => [for (final e in all) (e.name, (e.totalGrams * 10).round() / 10)];

String snap() => jsonEncode([for (final r in fit.recipes) r.toJson()]);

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

  group('a saved meal on the plate', () {
    test('as saved it is logged as one dish with the saved numbers', () {
      final r = lunch();
      final out = fit.logPlate(MealPlate([fit.plateDish(r, Meal.lunch)]), todayDate());
      final e = fit.foodLog.single;
      expect((out.added.single.id, e.foodId, e.servings, e.parts.length), (e.id, r.id, 1, 3));
      expect(e.toJson()..remove('id')..remove('at'), fit.dishEntry(r, meal: Meal.lunch).toJson()..remove('id')..remove('at'));
    });

    test('changed today: the log has the change, the saved meal stays', () {
      final r = lunch(), before = snap();
      final b = fit.plateDish(r, Meal.lunch);
      expect(b.changed, isFalse);
      b.foods.first.setCount(1);
      b.foods.removeLast();
      expect(b.changed, isTrue);
      final want = b.entries.fold(Macros.zero, (s, e) => s + e.total);
      fit.logPlate(MealPlate([b]), todayDate());
      final e = fit.foodLog.single;
      expect(snap(), before);
      expect((e.name, e.foodId), ('My lunch', r.id));
      expect(amounts(e.leaves), [('Roti (Chapati)', 40), ('Plain Dal', 150)]);
      for (final k in kNumberKeys) {
        expect(e.total.valueOf(k), closeTo(want.valueOf(k), 0.001), reason: k);
      }
      expect(fit.totalOn(todayDate()).kcal, closeTo(want.kcal, 0.51));
      expect(NutritionState.hcFoodRecord(e)['kcal'], closeTo(want.kcal, 0.01));
    });

    test('half and double scale every food and are not a change', () {
      final r = lunch(servings: 2);
      for (final n in [0.5, 2.0, 1.5]) {
        final b = fit.plateDish(r, Meal.lunch)..setFactor(n);
        expect(b.changed, isFalse, reason: '$n');
        expect(b.foods.first.entry.totalGrams, closeTo(40 * n, 0.001));
        fit.logPlate(MealPlate([b]), todayDate());
        expect(fit.foodLog.last.servings, n);
        expect(fit.foodLog.last.total.kcal, closeTo(r.perServing.kcal * n, 0.001));
      }
      final b = fit.plateDish(r, Meal.lunch)
        ..setFactor(0.5)
        ..setFactor(1);
      expect(b.changed, isFalse);
    });

    test('update: the saved meal follows, also for a pot of four at half a serving', () {
      final r = lunch(servings: 4);
      final b = fit.plateDish(r, Meal.lunch)..setFactor(0.5);
      b.foods.first.entry = b.foods.first.entry.copyWith(servings: b.foods.first.entry.servings * 2);
      final want = b.entries.fold(Macros.zero, (s, e) => s + e.total);
      final before = snap();
      final out = fit.logPlate(MealPlate([b..keep = PlateKeep.update]), todayDate());
      expect(amounts(fit.recipes.single.items), [('Roti (Chapati)', 160), ('Plain Dal', 150), ('Dahi (Curd)', 150)]);
      expect((fit.recipes.single.id, fit.recipes.single.servings), (r.id, 4));
      expect(fit.foodLog.single.total.kcal, closeTo(want.kcal, 0.001));
      out.undo();
      expect(fit.foodLog, isEmpty);
      expect(jsonDecode(snap()), jsonDecode(before));
    });

    test('update takes the foods beside it into the saved meal', () {
      final r = lunch();
      final b = fit.plateDish(r, Meal.lunch)..keep = PlateKeep.update;
      final extra = PlateBlock.food(fit.plateFood(part('banana', 118)), meal: Meal.lunch);
      fit.logPlate(MealPlate([b, extra]), todayDate());
      expect(fit.recipes.single.items.last.name, 'Banana');
      expect(fit.foodLog.single.parts.last.name, 'Banana');
    });

    test('just today keeps foods beside it as foods of their own', () {
      final b = fit.plateDish(lunch(), Meal.lunch);
      fit.logPlate(MealPlate([b, PlateBlock.food(fit.plateFood(part('banana', 118)), meal: Meal.lunch)]), todayDate());
      expect([for (final e in fit.foodLog) e.name], ['My lunch', 'Banana']);
      expect(fit.recipes.single.items, hasLength(3));
    });

    test('a new meal: both stay, undo removes the new one', () {
      final r = lunch();
      final b = fit.plateDish(r, Meal.lunch)..foods.removeAt(0);
      b
        ..keep = PlateKeep.copy
        ..newName = fit.newMealName(r.name);
      final out = fit.logPlate(MealPlate([b]), todayDate());
      expect([for (final r in fit.recipes) (r.name, r.items.length)], [('My lunch', 3), ('My lunch 2', 2)]);
      expect(fit.foodLog.single.foodId, fit.recipes.last.id);
      out.undo();
      expect(fit.recipes.single.id, r.id);
    });

    test('a meal changed just once is offered as saved, changed twice as eaten', () {
      final r = lunch();
      void eat(int days, double roti) {
        final b = fit.plateDish(r, Meal.lunch);
        b.foods.first.setCount(roti);
        fit.logPlate(MealPlate([b]), shiftDays(todayDate(), -days));
      }

      double offered() => fit.usualFor(Meal.lunch)!.foods.single.leaves.first.totalGrams;
      eat(2, 2);
      eat(1, 1);
      expect(fit.usualFor(Meal.lunch)!.times, 2);
      expect(offered(), closeTo(80, 0.001));
      eat(3, 1);
      expect(offered(), closeTo(40, 0.001));
    });

    test('meal prep in a saved meal: only what was eaten leaves the pot', () {
      final pot = fit.saveBatch(name: 'Rice pot', items: [part('steamed-rice', 1000)])!;
      final taken = fit.logFromBatch(pot, 200)!;
      final r = fit.saveRecipe('Bowl', [taken, part('dahi', 100)])!;
      fit.removeEntry(taken.id);
      final b = fit.plateDish(r, Meal.lunch);
      b.foods.first.setCount(300);
      final out = fit.logPlate(MealPlate([b]), todayDate());
      expect(fit.batchById(pot.id)!.leftGrams, closeTo(700, 0.01));
      out.undo();
      expect(fit.batchById(pot.id)!.leftGrams, closeTo(1000, 0.01));
    });
  });

  group('a logged meal opened again', () {
    test('nothing touched, nothing rewritten', () {
      fit.logRecipe(lunch(), meal: Meal.lunch);
      fit.logFood(food('banana'), servings: 1.18, meal: Meal.lunch);
      final before = jsonEncode([for (final e in fit.foodLog) e.toJson()]);
      final was = fit.mealFoods(todayDate(), Meal.lunch);
      fit.logPlate(fit.plateFrom(was, logged: true), todayDate(), was: was);
      expect(jsonEncode([for (final e in fit.foodLog) e.toJson()]), before);
    });

    test('a dish is changed inside, keeps its place and time, undo brings all back', () {
      fit.logRecipe(lunch(), meal: Meal.lunch);
      fit.logFood(food('banana'), servings: 1.18, meal: Meal.lunch);
      final old = [...fit.foodLog];
      final was = fit.mealFoods(todayDate(), Meal.lunch);
      final plate = fit.plateFrom(was, logged: true);
      final dish = plate.blocks.firstWhere((b) => b.isDish);
      dish.foods.first.setCount(1);
      dish.touched = true;
      plate.blocks.removeWhere((b) => !b.isDish);
      plate.blocks.add(PlateBlock.food(fit.plateFood(part('apple', 150)), meal: Meal.lunch));
      final out = fit.logPlate(plate, todayDate(), was: was);
      final e = fit.foodLog.firstWhere((e) => e.isDish);
      expect((e.id, e.at), (old.first.id, old.first.at));
      expect(e.leaves.first.totalGrams, closeTo(40, 0.001));
      expect([for (final e in fit.foodLog) e.name], ['My lunch', 'Apple']);
      out.undo();
      expect({for (final e in fit.foodLog) jsonEncode(e.toJson())}, {for (final e in old) jsonEncode(e.toJson())});
    });

    test('an old dish whose saved meal is gone can still be changed', () {
      final r = lunch();
      fit.logRecipe(r, meal: Meal.lunch, factor: 2);
      fit.deleteRecipe(r.id);
      final was = fit.mealFoods(todayDate(), Meal.lunch);
      final plate = fit.plateFrom(was, logged: true);
      final b = plate.blocks.single;
      expect((b.factor, b.foods.first.amount.count, b.changed), (2, 4, false));
      b.foods.removeAt(1);
      b.touched = true;
      fit.logPlate(plate, todayDate(), was: was);
      expect(amounts(fit.foodLog.single.leaves), [('Roti (Chapati)', 160), ('Dahi (Curd)', 300)]);
    });

    test('the backup keeps a changed meal and older rows', () {
      final b = fit.plateDish(lunch(), Meal.lunch);
      b.foods.first.setCount(1);
      fit.logPlate(MealPlate([b]), todayDate());
      fit.logQuick('Wedding', const Macros(kcal: 700), meal: Meal.lunch);
      final kcal = fit.totalOn(todayDate()).kcal;
      final saved = fit.toJson();
      expect(jsonEncode(saved), isNot(contains('plate_drafts')));
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.totalOn(todayDate()).kcal, closeTo(kcal, 0.01));
      expect(fit.plateFrom(fit.foodLog).blocks.first.foods, hasLength(3));
    });
  });

  group('amounts', () {
    test('pieces one by one, katoris in halves, grams in steps that fit', () {
      expect(stepOf(const LineAmount.count(0.75), up: true), 1);
      expect(stepOf(const LineAmount.count(0.75), up: false), 0.5);
      expect(stepOf(const LineAmount.count(1.25), up: false), 1);
      expect(stepOf(const LineAmount.count(2), up: true), 2.5);
      expect(stepOf(const LineAmount.count(1), up: false), 0.5);
      expect(stepOf(const LineAmount.count(0.5), up: false), 0.5);
      expect(stepOf(const LineAmount.count(0.5), up: true, fine: true), 0.75);
      LineAmount pieces(double n) => LineAmount.count(n, kind: PortionKind.unit, each: 40);
      expect([for (final n in [0.5, 1.0, 1.5, 2.0]) stepOf(pieces(n), up: true)], [1, 2, 2, 3]);
      expect([for (final n in [0.5, 1.0, 1.5, 2.0, 2.5]) stepOf(pieces(n), up: false)], [0.5, 0.5, 1, 1, 2]);
      expect(stepOf(const LineAmount.grams(5), up: true), 6);
      expect(stepOf(const LineAmount.grams(100), up: true), 110);
      expect(stepOf(const LineAmount.grams(100), up: false), 90);
      expect(stepOf(const LineAmount.grams(300), up: true), 350);
      expect(stepOf(const LineAmount.grams(350), up: false), 300);
      expect(stepOf(const LineAmount.grams(1), up: false), 1);
    });

    test('a food comes with the amount eaten most often', () {
      expect(fit.plateFood(fit.plateStart(food('roti'), Meal.lunch)).amount.count, 1);
      for (final n in [3.0, 2.0, 3.0]) {
        fit.logFood(food('roti'), servings: n * 0.4);
      }
      expect(fit.plateFood(fit.plateStart(food('roti'), Meal.lunch)).amount.count, 3);
      final rice = fit.plateStart(food('rice'), Meal.lunch);
      expect((rice.cooked > 0, rice.shownGrams.round()), (true, 150));
    });
  });

  group('the window', () {
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(tester.takeException(), isNull);
    }

    Future<void> open(WidgetTester tester, {Size size = const Size(393, 852), double text = 1}) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.view.padding = const FakeViewPadding(bottom: 48);
      tester.view.viewPadding = const FakeViewPadding(bottom: 48);
      tester.platformDispatcher.textScaleFactorTestValue = text;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.goNutritionTab();
      fit.pickMeal(Meal.lunch);
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
    }

    Future<void> close(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    }

    var taps = 0;

    Finder inside(String text) => find.descendant(of: find.byType(CustomScrollView).last, matching: find.textContaining(text));

    Future<void> see(WidgetTester tester, Finder f) async {
      final list = find.byType(CustomScrollView);
      if (f.evaluate().isEmpty && list.evaluate().isNotEmpty) {
        await tester.scrollUntilVisible(f, 160,
            scrollable: find.descendant(of: list.last, matching: find.byType(Scrollable)).first, maxScrolls: 40);
      }
      await Scrollable.ensureVisible(tester.element(f.last), alignment: 0.4);
      await settle(tester);
    }

    Future<void> tap(WidgetTester tester, Finder f) async {
      await see(tester, f);
      await tester.tap(f.last);
      taps++;
      await settle(tester);
    }

    Future<void> leave(WidgetTester tester) async {
      await tester.binding.handlePopRoute();
      await settle(tester);
    }

    final door = find.byWidgetPredicate((w) => w is GoButton);
    final log = find.textContaining(RegExp('^Log lunch'));
    Future<void> undo(WidgetTester tester) async {
      for (var i = 0; i < 30 && find.text(t.undo).evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      await tester.tap(find.text(t.undo));
      await settle(tester);
    }

    for (final some in [false, true]) {
      testWidgets('the page has one add door and no plus, ${some ? 'with food' : 'empty'}', (tester) async {
        final sem = tester.ensureSemantics();
        if (some) fit.logRecipe(lunch(), meal: Meal.lunch);
        await open(tester);
        expect(door, findsOneWidget);
        final adds = find.byWidgetPredicate((w) => w is Semantics && (w.properties.label ?? '').startsWith('Add to '));
        expect(adds, findsNWidgets(some ? 1 : 2), reason: 'the empty plate is the same door');
        for (final gone in [t.scanRow, t.searchFoodsPrompt, t.memoTitle, t.quickAdd]) {
          expect(find.bySemanticsLabel(gone), findsNothing, reason: gone);
        }
        final page = find.byType(NutritionScreen);
        Finder plus(IconData i) => find.descendant(of: page, matching: find.byIcon(i));
        for (final i in [PhosphorIconsBold.plus, PhosphorIconsRegular.plus]) {
          expect(plus(i), findsNothing, reason: 'also further down, the page is built whole');
        }
        expect(find.text(t.mealPlansTitle), findsOneWidget);
        expect(find.text(t.plateTabEmpty), findsNWidgets(some ? 3 : 4));
        await tester.tap(door);
        await settle(tester);
        expect(find.text(t.addToMeal('lunch')), findsWidgets);
        expect(find.byType(CustomScrollView), findsOneWidget);
        await leave(tester);
        expect(find.byType(BottomSheet), findsNothing);
        if (!some) {
          tester.widget<Thali>(find.byType(Thali)).onAdd!();
          await settle(tester);
          expect(find.byType(CustomScrollView), findsOneWidget);
        } else {
          expect(tester.widget<Thali>(find.byType(Thali)).onAdd, isNull);
        }
        sem.dispose();
        await close(tester);
      });
    }

    testWidgets('taps: same meal, one roti less, one new food', (tester) async {
      lunch();
      final saved = snap();
      await open(tester);
      taps = 0;
      await tap(tester, door);
      await tap(tester, inside('My lunch'));
      await tap(tester, log);
      expect(taps, 3);
      expect(fit.foodLog.single.leaves.first.totalGrams, closeTo(80, 0.001));
      await undo(tester);
      expect(fit.foodLog, isEmpty);

      taps = 0;
      await tap(tester, door);
      await tap(tester, inside('My lunch'));
      await tap(tester, find.bySemanticsLabel(t.plateLess('Roti (Chapati)')));
      expect(find.text(t.plateToday), findsOneWidget);
      await tap(tester, log);
      expect(taps, 4);
      expect(fit.foodLog.single.leaves.first.totalGrams, closeTo(40, 0.001));
      expect(snap(), saved, reason: 'the saved meal is never changed silently');
      await undo(tester);

      taps = 0;
      await tap(tester, door);
      await tap(tester, find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'banana');
      await settle(tester);
      await tap(tester, find.text('Banana'));
      await tap(tester, log);
      expect(taps, 4);
      expect(fit.foodLog.single.name, 'Banana');
      await close(tester);
    });

    for (final (size, text) in [(const Size(393, 852), 1.0), (const Size(320, 640), 1.5)]) {
      testWidgets('the search keeps the keyboard with food on the plate, ${size.width.round()} at $text', (tester) async {
        lunch();
        await open(tester, size: size, text: text);
        await tap(tester, door);
        await tap(tester, inside('My lunch'));
        await see(tester, find.byType(TextField));
        await tester.showKeyboard(find.byType(TextField));
        await settle(tester);
        final field = tester.state(find.byType(EditableText));
        for (final typed in ['b', 'ba', 'ban', 'ba', '']) {
          tester.testTextInput.enterText(typed);
          await settle(tester);
          expect(tester.state(find.byType(EditableText)), same(field), reason: typed);
          expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue, reason: typed);
          expect(tester.widget<EditableText>(find.byType(EditableText)).controller.text, typed);
        }
        await close(tester);
      });
    }

    testWidgets('the example is only an example', (tester) async {
      await open(tester);
      await tap(tester, door);
      await tap(tester, find.textContaining(t.mealLineExample));
      expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
      expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
      await close(tester);
    });

    testWidgets('fasting foods are offered on a fasting day, also to a new person', (tester) async {
      await open(tester);
      await tap(tester, door);
      expect(find.text(t.plateFastFoods), findsNothing);
      await leave(tester);
      for (final kind in [FastKind.fruits, FastKind.vratMeal]) {
        fit.setFastDay(todayDate(), kind);
        expect(fit.fastFoodIdeas(todayDate()), hasLength(6), reason: kind.name);
      }
      expect(fit.fastFoodIdeas(shiftDays(todayDate(), 1)), isEmpty);
      await settle(tester);
      await tap(tester, door);
      expect(find.text(t.plateFastFoods), findsOneWidget);
      await tap(tester, find.text('Banana'));
      await tap(tester, log);
      expect(fit.foodLog.single.name, 'Banana');
      await close(tester);
    });

    testWidgets('Food and Home say the same number for the day', (tester) async {
      fit.foodLog.addAll([
        for (final (i, kcal) in [100.5, 200.5, 90.5].indexed)
          FoodEntry(id: 'x$i', at: todayDate().add(Duration(hours: 9 + i)), meal: Meal.lunch, name: 'Food $i', per: Macros(kcal: kcal)),
      ]);
      expect(fit.dayEnergy(todayDate()), 393);
      expect(fit.energyOf(fit.totalOn(todayDate()).kcal), 393);
      fit.setUseKj(true);
      expect(fit.energyOf(fit.totalOn(todayDate()).kcal), fit.dayEnergy(todayDate()));
      fit.setUseKj(false);
      await open(tester);
      expect(find.textContaining('393'), findsWidgets);
      expect(find.textContaining('392'), findsNothing);
      fit.goHome();
      await settle(tester);
      expect(find.textContaining('392', skipOffstage: false), findsNothing);
      await close(tester);
    });

    testWidgets('something else than the usual meal is one tap away', (tester) async {
      final r = lunch();
      for (final days in [1, 2]) {
        fit.logPlate(MealPlate([fit.plateDish(r, Meal.lunch)]), shiftDays(todayDate(), -days));
      }
      await open(tester);
      await tap(tester, find.text(t.plateElse));
      expect(find.byType(TextField), findsOneWidget);
      expect(fit.foodLog, hasLength(2));
      await close(tester);
    });

    testWidgets('one more food goes into the saved meal, one comes out, only today', (tester) async {
      lunch();
      final saved = snap();
      await open(tester);
      await tap(tester, door);
      await tap(tester, inside('My lunch'));
      await tap(tester, find.bySemanticsLabel(t.plateAddFoodTo('My lunch')));
      expect(find.text(t.plateInto('My lunch')), findsOneWidget);
      expect(tester.testTextInput.isVisible, isTrue, reason: 'the keyboard is ready');
      expect(log, findsNothing, reason: 'nothing is logged by accident while choosing');
      await tester.enterText(find.byType(TextField), 'banana');
      await settle(tester);
      await tap(tester, find.text('Banana'));
      expect(find.text(t.plateInto('My lunch')), findsNothing);
      expect(find.bySemanticsLabel(t.foodRemoveAdded('Banana')), findsOneWidget);
      expect(find.text(t.plateToday), findsOneWidget);
      await tap(tester, find.bySemanticsLabel(t.foodRemoveAdded('Roti (Chapati)')));
      await tap(tester, log);
      final e = fit.foodLog.single;
      expect(e.name, 'My lunch');
      expect([for (final x in e.leaves) x.name], contains('Banana'));
      expect([for (final x in e.leaves) x.name], isNot(contains('Roti (Chapati)')));
      expect(snap(), saved, reason: 'the saved meal is never changed silently');
      await close(tester);
    });

    testWidgets('the added food can stay in the saved meal, and back leaves the meal alone', (tester) async {
      lunch();
      final before = fit.recipes.single.items.length;
      await open(tester);
      await tap(tester, door);
      await tap(tester, inside('My lunch'));
      await tap(tester, find.bySemanticsLabel(t.plateAddFoodTo('My lunch')));
      await leave(tester);
      expect(find.text(t.plateInto('My lunch')), findsNothing);
      expect(log, findsOneWidget);
      await tap(tester, find.bySemanticsLabel(t.plateAddFoodTo('My lunch')));
      await tester.enterText(find.byType(TextField), 'banana');
      await settle(tester);
      await tap(tester, find.text('Banana'));
      await tap(tester, find.text(t.plateToday));
      await tap(tester, find.text(t.plateUpdate));
      await tap(tester, log);
      expect(fit.recipes.single.items, hasLength(before + 1));
      expect(fit.recipes.single.items.last.name, 'Banana');
      await close(tester);
    });

    testWidgets('after scrolling by hand the keyboard is ready for the added food', (tester) async {
      lunch();
      await open(tester, size: const Size(320, 640));
      await tap(tester, door);
      await tap(tester, inside('My lunch'));
      final list = find.byType(CustomScrollView).last;
      await tester.drag(list, const Offset(0, -200));
      await settle(tester);
      final add = find.bySemanticsLabel(t.plateAddFoodTo('My lunch'));
      await tester.tapAt(tester.getCenter(add));
      await tester.pump();
      await settle(tester);
      expect(find.text(t.plateInto('My lunch')), findsOneWidget);
      expect(tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus, isTrue);
      expect(tester.testTextInput.isVisible, isTrue);
      await close(tester);
    });

    testWidgets('small phone, large text, keyboard: the food typed for a saved meal is in sight', (tester) async {
      lunch();
      await open(tester, size: const Size(320, 640), text: 1.4);
      await tap(tester, door);
      await see(tester, inside('My lunch'));
      await tap(tester, inside('My lunch'));
      await see(tester, find.bySemanticsLabel(t.plateAddFoodTo('My lunch')));
      await tap(tester, find.bySemanticsLabel(t.plateAddFoodTo('My lunch')));
      expect(tester.testTextInput.isVisible, isTrue, reason: 'the keyboard is ready, also after scrolling');
      expect(tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus, isTrue);
      final scan = tester.getRect(find.bySemanticsLabel(t.scanRow)), field = tester.getRect(find.byType(TextField));
      expect((scan.center.dy - field.center.dy).abs(), lessThan(12), reason: 'the barcode button is beside the search');
      tester.view.viewInsets = FakeViewPadding(bottom: 270 * tester.view.devicePixelRatio);
      addTearDown(tester.view.resetViewInsets);
      await tester.enterText(find.byType(TextField), 'banana');
      await settle(tester);
      expect(find.text(t.addToMeal('My lunch')), findsOneWidget);
      expect(find.bySemanticsLabel(t.scanRow), findsNothing, reason: 'no row of its own for the barcode button while typing');
      expect(tester.getRect(find.text('Banana').first).top, lessThan(640 - 270));
      await close(tester);
    });

    testWidgets('a tap on an ingredient of a saved meal opens that ingredient', (tester) async {
      final r = lunch();
      await open(tester);
      showRecipeSheet(tester.element(find.byType(Scaffold).first), r, Meal.lunch);
      await settle(tester);
      await tester.tap(find.text('Roti (Chapati)').last);
      await settle(tester);
      final sheet = find.byWidgetPredicate((w) => '${w.runtimeType}' == '_LogFoodSheet');
      expect(sheet, findsOneWidget);
      expect(find.descendant(of: sheet, matching: find.text('Roti (Chapati)')), findsWidgets);
      await close(tester);
    });

    test('calories of a thousand and more have a comma everywhere', () {
      final big = Macros(kcal: 1481, protein: 1, carbs: 1, fat: 1);
      expect(fit.energyText(1481), contains('1,481'));
      expect(fit.energyOfMacros(big), contains('1,481'));
    });

    testWidgets('a meal from another day comes to the plate first', (tester) async {
      final r = lunch();
      fit.logRecipe(r, meal: Meal.lunch);
      fit.foodLog[0] = fit.foodLog.single.copyWith(at: atClock(shiftDays(todayDate(), -2), 13, 0));
      fit.notifyListeners();
      await open(tester);
      showMealMenu(tester.element(find.byType(Scaffold).first), Meal.lunch, const []);
      await settle(tester);
      await tester.tap(find.textContaining('My lunch').last);
      await settle(tester);
      expect(fit.foodLog, hasLength(1), reason: 'nothing is logged yet');
      await tap(tester, find.bySemanticsLabel(t.foodRemoveAdded('Roti (Chapati)')));
      await tap(tester, log);
      expect(fit.foodLog, hasLength(2));
      expect([for (final x in fit.foodLog.last.leaves) x.name], isNot(contains('Roti (Chapati)')));
      expect([for (final x in fit.foodLog.first.leaves) x.name], contains('Roti (Chapati)'));
      await close(tester);
    });

    testWidgets('each of the three choices', (tester) async {
      lunch();
      await open(tester);
      Future<void> less() async {
        await tap(tester, door);
        await tap(tester, inside('My lunch'));
        expect(find.text(t.plateToday), findsNothing);
        await tap(tester, find.bySemanticsLabel(t.foodRemoveAdded('Dahi (Curd)')));
      }

      await less();
      await tap(tester, find.text(t.plateToday));
      await tap(tester, find.text(t.plateUpdate));
      expect(fit.recipes.single.items, hasLength(3), reason: 'nothing before the log button');
      await tap(tester, log);
      expect(fit.recipes.single.items, hasLength(2));
      await tester.pump(const Duration(seconds: 8));

      fit.updateRecipe(fit.recipes.single.id, [part('roti', 80), part('plain-dal', 150), part('dahi', 150)]);
      await less();
      await tap(tester, find.text(t.plateToday));
      await tap(tester, find.text(t.plateCopyNew));
      expect(find.widgetWithText(TextField, 'My lunch 2'), findsOneWidget);
      await tap(tester, find.text(titleCase(t.save)));
      expect(find.text(t.plateNamed('My lunch 2')), findsOneWidget);
      await tap(tester, log);
      expect([for (final r in fit.recipes) (r.name, r.items.length)], [('My lunch', 3), ('My lunch 2', 2)]);
      await close(tester);
    });

    testWidgets('half a meal, and a removed food comes back with undo', (tester) async {
      lunch();
      await open(tester);
      await tap(tester, door);
      await tap(tester, inside('My lunch'));
      await tap(tester, find.bySemanticsLabel(t.plateLess('My lunch')));
      expect(find.text(t.dishServings('0.5')), findsOneWidget);
      expect(find.text('1 piece'), findsOneWidget);
      expect(find.text(t.plateToday), findsNothing, reason: 'half a meal is the same meal');
      await tap(tester, find.bySemanticsLabel(t.foodRemoveAdded('Plain Dal')));
      expect(inside('Plain Dal'), findsNothing);
      await undo(tester);
      expect(inside('Plain Dal'), findsOneWidget);
      expect(find.text(t.plateToday), findsNothing);
      await tap(tester, log);
      expect(amounts(fit.foodLog.single.leaves), [('Roti (Chapati)', 40), ('Plain Dal', 75), ('Dahi (Curd)', 75)]);
      await close(tester);
    });

    testWidgets('a wrong swipe loses nothing, also when the app was closed', (tester) async {
      await open(tester);
      await tap(tester, door);
      await tester.enterText(find.byType(TextField), '2 roti, 1 dal');
      await settle(tester);
      await tap(tester, find.textContaining('Add all'));
      await leave(tester);
      expect(fit.foodLog, isEmpty);
      expect(find.text(t.plateKept), findsOneWidget);
      expect(find.text(t.plateGoOn('lunch')), findsOneWidget);
      expect(find.text(t.plateGoOnHint(2)), findsOneWidget);
      final kept = MealPlate.fromJson(fit.draftOf(todayDate(), Meal.lunch)!.toJson(), fit.foodById)!;
      expect([for (final b in kept.blocks) (b.foods.single.entry.name, b.foods.single.amount.count)],
          [('Roti (Chapati)', 2), ('Plain Dal', 1)]);
      await tap(tester, find.text(t.plateGoOn('lunch')));
      expect(find.text('2 pieces'), findsOneWidget);
      await tap(tester, log);
      expect(fit.foodLog, hasLength(2));
      expect(fit.draftOf(todayDate(), Meal.lunch), isNull);
      fit.keepDraft(todayDate(), Meal.dinner, kept);
      fit.resetAllData();
      expect(fit.draftOf(todayDate(), Meal.dinner), isNull);
      await close(tester);
    });

    testWidgets('looking at the usual meal first does not leave a plate behind', (tester) async {
      for (final i in [1, 2]) {
        final e = fit.logFood(food('roti'), servings: 0.8, meal: Meal.lunch);
        fit.foodLog[fit.foodLog.indexWhere((x) => x.id == e.id)] = e.copyWith(at: atClock(shiftDays(todayDate(), -i), 13, 0));
      }
      fit.notifyListeners();
      await open(tester);
      expect(door, findsOneWidget);
      await tap(tester, find.text(t.plateChangeFirst));
      expect(find.text('2 pieces'), findsOneWidget);
      await leave(tester);
      expect(find.text(t.plateSame), findsOneWidget);
      expect(find.text(t.plateKept), findsNothing);
      await tap(tester, find.text(t.plateChangeFirst));
      await tap(tester, find.bySemanticsLabel(t.plateMoreOf('Roti (Chapati)')));
      await tap(tester, log);
      expect(fit.mealFoods(todayDate(), Meal.lunch).single.totalGrams, closeTo(120, 0.001));
      await close(tester);
    });

    testWidgets('a logged meal is opened again and changed line by line', (tester) async {
      fit.logRecipe(lunch(), meal: Meal.lunch);
      final id = fit.foodLog.single.id;
      await open(tester);
      await tap(tester, find.text(t.mealLineChange));
      expect(find.text(t.plateEdit('lunch')), findsOneWidget);
      await tap(tester, find.bySemanticsLabel(t.plateMoreOf('Roti (Chapati)')));
      await leave(tester);
      expect(find.text(t.keepTitle), findsOneWidget, reason: 'a change asks before it is lost');
      await tap(tester, find.text(t.keepWriting));
      await tap(tester, find.textContaining(RegExp('^Save lunch')));
      expect(fit.foodLog.single.id, id);
      expect(fit.foodLog.single.leaves.first.totalGrams, closeTo(120, 0.001));
      expect(fit.recipes.single.items.first.totalGrams, closeTo(80, 0.001));
      await undo(tester);
      expect(fit.foodLog.single.leaves.first.totalGrams, closeTo(80, 0.001));
      await close(tester);
    });

    testWidgets('the plate is saved as a meal under a suggested name', (tester) async {
      await open(tester);
      await tap(tester, door);
      await tester.enterText(find.byType(TextField), '2 roti, 1 dal');
      await settle(tester);
      await tap(tester, find.textContaining('Add all'));
      await tap(tester, find.text(t.plateSaveThis));
      expect(find.widgetWithText(TextField, 'Roti, Plain Dal'), findsOneWidget);
      await tap(tester, find.text(titleCase(t.save)));
      expect(fit.recipes.single.items, hasLength(2));
      expect(find.text(t.plateSaveThis), findsNothing);
      await tap(tester, log);
      expect(fit.foodLog.single.foodId, fit.recipes.single.id);
      await close(tester);
    });

    testWidgets('everything the old menu had is behind one row, and lands on the plate', (tester) async {
      final e = fit.logFood(food('banana'), servings: 1.18, meal: Meal.lunch);
      fit.foodLog[0] = e.copyWith(at: atClock(shiftDays(todayDate(), -1), 13, 0));
      fit.notifyListeners();
      await open(tester);
      await tap(tester, door);
      await tap(tester, find.text(t.plateNotIn));
      for (final x in [t.plateBrowse, t.newFood, t.dishNew, t.plateOnlyCalories, t.plateCopyDay, t.memoTitle]) {
        expect(find.text(x), findsWidgets, reason: x);
      }
      await tap(tester, find.text(t.plateOnlyCalories));
      await tester.enterText(find.byType(TextField).at(find.byType(TextField).evaluate().length - 4), '300');
      await tap(tester, find.widgetWithText(PrimaryButton, t.platePut));
      expect(fit.foodLog, hasLength(1), reason: 'only on the plate');
      expect(find.text('Log lunch, 300 kcal'), findsOneWidget);
      await tap(tester, find.text(t.plateNotIn));
      await tap(tester, find.text(t.plateCopyDay));
      await tap(tester, find.text(t.nutritionYesterday).first);
      expect(find.text('Banana'), findsWidgets);
      await tap(tester, log);
      expect([for (final e in fit.mealFoods(todayDate(), Meal.lunch)) e.name]..sort(), ['', 'Banana']);
      await tester.pump(const Duration(seconds: 8));
      await tap(tester, door);
      await tap(tester, find.text(t.plateNotIn));
      await tap(tester, find.text(t.plateBrowse));
      expect(find.text(catName(FoodCat.fruit)), findsOneWidget);
      expect(find.text(t.plateBrowseBack), findsOneWidget);
      await leave(tester);
      expect(find.text(t.plateBrowseBack), findsNothing);
      expect(find.text(t.addToMeal('lunch')), findsOneWidget, reason: 'back leaves the list first, then the window');
      await close(tester);
    });

    testWidgets('hidden calories and an eating disorder answer: no calories in the window', (tester) async {
      lunch();
      fit.confirmBody(60);
      fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy, safety: const PlanSafety({HealthFact.eating})));
      fit.setTracker(Tracker.calories, false);
      await open(tester);
      final bad = RegExp(r'kcal|\bkJ\b|calorie', caseSensitive: false);
      await tap(tester, door);
      expect(find.textContaining(bad), findsNothing);
      await tap(tester, inside('My lunch'));
      expect(find.textContaining(bad), findsNothing);
      expect(find.textContaining('protein'), findsNothing);
      await tap(tester, find.text(t.plateNotIn));
      expect(find.textContaining(bad), findsNothing);
      await leave(tester);
      await tap(tester, find.text('Log lunch'));
      expect(fit.foodLog.single.total.kcal, greaterThan(0), reason: 'the numbers are kept, only not shown');
      await close(tester);
    });

    testWidgets('under 18 the window never says how much is too much', (tester) async {
      fit.profile
        ..age = 15
        ..weightKg = 50;
      fit.bodyKnown = true;
      expect(fit.foodRules.minor, isTrue);
      final big = fit.saveRecipe('Feast', [for (var i = 0; i < 4; i++) part('samosa', 200)])!;
      fit.logRecipe(big, meal: Meal.breakfast, factor: 2);
      await open(tester);
      await tap(tester, door);
      await tap(tester, find.text('Feast'));
      await tap(tester, find.textContaining('g protein'));
      expect(find.textContaining(RegExp('over|too much', caseSensitive: false)), findsNothing);
      await close(tester);
    });

    for (final (size, text) in const [(Size(320, 640), 1.6), (Size(320, 640), 1.0), (Size(360, 780), 1.3), (Size(393, 852), 1.0)]) {
      testWidgets('fits ${size.width.round()} at text $text above the phone buttons', (tester) async {
        fit.saveRecipe('A very long name for a saved lunch at the office with friends', [
          part('roti', 80), part('plain-dal', 150), part('steamed-rice', 150), part('ghee', 5), part('salt', 1.5),
          fit.dishEntry(lunch()),
        ]);
        fit.logFood(food('banana'), servings: 1.18, meal: Meal.breakfast);
        await open(tester, size: size, text: text);
        await tap(tester, door);
        await tap(tester, find.textContaining('A very long name'));
        final floor = size.height - 48;
        expect(tester.getRect(log).bottom, lessThan(floor));
        await tap(tester, find.bySemanticsLabel(t.plateMoreOf('Plain Dal')).first);
        await see(tester, find.text(t.plateNotIn));
        await tap(tester, find.text(t.plateToday));
        await tap(tester, find.text(t.plateUpdate));
        expect(tester.getRect(log).bottom, lessThan(floor));
        await tester.enterText(find.byType(TextField), '2 roti, zzqq');
        await settle(tester);
        await tap(tester, find.textContaining('Add all'));
        expect(tester.getRect(log).bottom, lessThan(floor));
        for (final e in find.bySemanticsLabel(RegExp('^(More|Less|Remove) ')).evaluate()) {
          final box = tester.getSize(find.byElementPredicate((x) => x == e));
          expect(box.width >= 44 && box.height >= 44, isTrue, reason: '${e.widget} $box');
        }
        await tap(tester, log);
        expect(fit.foodLog.last.parts.map((e) => e.name), contains('Roti (Chapati)'), reason: 'with "update" the food beside it belongs to the meal');
        expect(fit.recipes.firstWhere((r) => r.name.startsWith('A very')).items, hasLength(7));
        await settle(tester);
        await tap(tester, find.text(t.mealLineChange));
        expect(tester.getRect(find.textContaining(RegExp('^Save lunch'))).bottom, lessThan(floor));
        await close(tester);
      });
    }
  });
}
