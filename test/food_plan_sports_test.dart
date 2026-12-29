import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/mobility.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/log_sport_sheet.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/screens/split_screen.dart' show PickChip;
import 'package:gymmane/services/exercise_match.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/near_words.dart';
import 'package:gymmane/services/nutrition_widgets.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/exercise_art.dart';
import 'package:gymmane/widgets/plan_parts.dart';
import 'package:gymmane/widgets/ui_kit.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    await FoodLibrary.load();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.forgetPlanSafety();
    fit.onboarded = true;
    fit.gamification = false;
    fit.nutritionBeta = true;
    fit.setLanguage('en');
  });

  group('no goal until the person gave her own facts', () {
    void eat() => fit.logQuick('Dal', const Macros(kcal: 640, protein: 20), meal: Meal.lunch);

    test('nothing invented anywhere', () {
      eat();
      final today = todayDate();
      expect(fit.bodyKnown, isFalse);
      expect(fit.foodGoalKnown, isFalse);
      expect(fit.kcalBudgetOn(today), 0);
      expect(fit.goalsFor(today).protein, 0);
      expect(fit.kcalPctOn(today), 0);
      expect(fit.foodInsightsAllowed, isFalse);
      expect(fit.weekNutrition()!.kcalMet, 0);
      expect(NutritionWidgets.signature(), isNot(contains('2649')));
      fit.setAddBurned(true);
      fit.logActivity('football', end: DateTime.now(), sec: 3600);
      expect(fit.kcalBudgetOn(today), 0);
    });

    test('changing the water goal does not bring back an invented number', () {
      fit.setNutritionGoals(fit.activeGoals.copyWith(waterMl: 3000));
      expect(fit.activeGoals.waterMl, 3000);
      expect(fit.foodGoalKnown, isFalse);
      expect(fit.activeGoals.kcal, 0);
    });

    test('an own number counts, and earlier days do not get an invented one', () {
      fit.foodLog.add(FoodEntry(id: 'a', at: shiftDays(todayDate(), -5), meal: Meal.lunch, name: 'Rice'));
      fit.setOwnCalories(1800);
      expect(fit.foodGoalKnown, isTrue);
      expect(fit.kcalBudgetOn(todayDate()), 1800);
      expect(fit.goalsFor(shiftDays(todayDate(), -5)).kcal, 1800);
    });

    test('facts bring the number, and it survives a backup', () {
      fit.updateProfile(sex: 'female', ageDelta: 0, heightDelta: 0);
      expect(fit.kcalBudgetOn(todayDate()), 0);
      fit.updateProfile(weightDelta: 0);
      expect(fit.kcalBudgetOn(todayDate()), greaterThan(1000));
      final saved = fit.toJson();
      fit.resetAllData();
      expect(fit.bodyKnown, isFalse);
      expect(fit.tryApplyBackup(saved), isTrue);
      expect(fit.bodyKnown, isTrue);
      fit.resetAllData();
      final unknown = fit.toJson();
      expect(fit.tryApplyBackup({...unknown}), isTrue);
      expect(fit.bodyKnown, isFalse);
      (unknown['profile'] as Map).remove('open');
      expect(fit.tryApplyBackup({...unknown}..remove('bodyKnown')), isTrue);
      expect(fit.bodyKnown, isTrue);
    });

    test('the first weight becomes the first weigh-in, only once', () {
      fit.saveFirstWeight(61);
      expect(fit.bodyweight, isEmpty);
      fit.confirmBody(61);
      expect(fit.bodyweight.single.kg, 61);
      fit.saveFirstWeight(70);
      expect(fit.bodyweight.single.kg, 61);
    });
  });

  group('food search', () {
    List<String> find(String q, [String lang = 'en']) => [for (final f in FoodLibrary.search(q, lang)) f.slug];

    test('whole words first, then word starts, then inside', () {
      final roti = find('roti');
      expect(roti.first, 'roti');
      expect(roti.last, 'rotisserie-chicken');
      expect(find('roti', 'hi').take(4), isNot(contains('rotisserie-chicken')));
      expect(find('रोटी', 'hi').first, 'roti');
      final tea = find('tea');
      expect(tea.indexOf('green-tea'), lessThan(tea.indexOf('beef-steak')));
    });

    test('Indian spellings and small slips', () {
      for (final (typed, slug) in const [
        ('daal', 'dal-tadka'), ('dahl', 'plain-dal'), ('sabji', 'aloo-sabzi'), ('subzi', 'aloo-sabzi'), //
        ('chapati', 'roti'), ('chapathi', 'roti'), ('fulka', 'phulka'), ('panner', 'paneer'), ('chaval', 'steamed-rice'),
        ('dahi', 'dahi'), ('curd', 'dahi'), ('idly', 'idli'), ('dosai', 'plain-dosa'), ('sambhar', 'sambar'),
        ('pohe', 'poha'), ('chiken biryani', 'chicken-biryani'), ('khichri', 'khichdi'), ('bananna', 'banana'),
      ]) {
        expect(find(typed), contains(slug), reason: typed);
      }
      expect(FoodLibrary.searchDishes('daal chaval', 'en').single.id, 'dal-chawal');
      expect(find('xyzzy'), isEmpty);
    });

    test('one slip, never for short words', () {
      expect(oneSlip('panner', 'paneer'), isTrue);
      expect(oneSlip('deadlfit', 'deadlift'), isTrue);
      expect(oneSlip('chapathi', 'chapati'), isTrue);
      expect(oneSlip('egg', 'eggs'), isFalse);
      expect(oneSlip('roti', 'rice'), isFalse);
    });

    test('unsuitable food is marked for the eating style', () {
      bool ok(String slug, EatStyle s) => FoodLibrary.byId('a:$slug')!.item('en').suits(s);
      expect(ok('rotisserie-chicken', EatStyle.vegetarian), isFalse);
      expect(ok('chicken-broth', EatStyle.vegetarian), isFalse);
      expect(ok('egg-curry', EatStyle.vegetarian), isFalse);
      expect(ok('egg-curry', EatStyle.eggs), isTrue);
      expect(ok('eggplant', EatStyle.vegan), isTrue);
      expect(ok('paneer', EatStyle.vegetarian), isTrue);
      expect(ok('paneer', EatStyle.vegan), isFalse);
      expect(ok('soy-milk', EatStyle.vegan), isTrue);
      expect(ok('aloo-gobi', EatStyle.jain), isFalse);
      expect(ok('chole', EatStyle.jain), isTrue);
      expect(dishSuits(FoodLibrary.dishes.firstWhere((d) => d.id == 'chicken-thali'), EatStyle.vegetarian), isFalse);
      expect(dishSuits(FoodLibrary.dishes.firstWhere((d) => d.id == 'dal-chawal'), EatStyle.vegan), isTrue);
    });

    test('exercise search forgives a slip', () {
      List<String> names(String q) => [for (final e in kExercises.where(exerciseSearch(q))) e.name];
      expect(names('puship'), contains('Push-up'));
      expect(names('benchpres'), contains('Barbell Bench Press'));
      expect(names('skipping'), contains('Jump Rope'));
      expect(names('xyzzy'), isEmpty);
    });
  });

  test('portions read well with halves', () {
    expect(portionCount(PortionKind.unit, 1), '1 piece');
    expect(portionCount(PortionKind.unit, 1.5), '1.5 pieces');
    expect(portionCount(PortionKind.bowl, 3), '3 katoris');
  });

  test('protein ideas stay small next to the day', () {
    for (final style in EatStyle.values) {
      for (final day in const [1430, 2000, 2600]) {
        final kcal = [for (final f in planFoods(style, dayKcal: day)) f.kcal]..sort((a, b) => b.compareTo(a));
        expect(kcal.first, lessThanOrEqualTo(day / 3));
        expect(kcal.take(3).reduce((a, b) => a + b), lessThanOrEqualTo(day / 2 + 1), reason: '$style $day');
      }
    }
  });

  group('sports', () {
    const added = ['yoga', 'surya-namaskar', 'cricket', 'kabaddi', 'kho-kho', 'pilates', 'aerobics'];

    test('every new sport is complete', () {
      for (final id in added) {
        final ex = fit.exerciseById(id)!;
        expect(fit.kindOf(ex), 'sport', reason: id);
        expect(fit.isCardio(id), isTrue, reason: id);
        expect(sportIcon(id), isNotNull, reason: id);
        expect(kSportMets[id], greaterThan(1), reason: id);
        expect(ex.steps, isNotEmpty);
        expect(mobilityFor(const [], sports: [id], warm: true), isNotEmpty);
      }
      for (final id in kSportIcons.keys) {
        expect(sportIcon(id), isNotNull, reason: id);
        expect(kLoggableSports.where((x) => x == id), hasLength(1), reason: id);
      }
      expect(kLoggableSports.toSet().length, kLoggableSports.length);
      expect(kLoggableSports.indexOf('cricket'), lessThan(10));
      expect(kExercises.map((Exercise e) => e.id).toSet().length, kExercises.length);
    });

    test('calories, distinct sports and the day title', () {
      fit.addBodyweight(60);
      final s = fit.logActivity('surya-namaskar', end: DateTime.now(), sec: 1800);
      expect(fit.cardioKcal(s, s.exercises.single)!.total, closeTo(3.3 * 60 / 2, 1));
      final rope = fit.logActivity('jump-rope', end: DateTime.now(), sec: 600);
      expect(fit.cardioKcal(rope, rope.exercises.single)!.total, closeTo(8.8 * 60 / 6, 1));
      expect(fit.workOf([rope]).sports, ['jump-rope']);
      expect(fit.workOf([rope]).muscles, isEmpty);
      fit.logActivity('yoga', end: DateTime.now(), sec: 1800);
      expect(fit.awardValue(AwardId.sports3), 3);
      expect(fit.healthWorkoutType(s), 'yoga');
    });
  });

  test('a glass from Home goes to the right day and can be undone', () {
    final yesterday = shiftDays(todayDate(), -1);
    final sip = fit.addGlass(yesterday);
    expect(fit.waterOn(yesterday), 250);
    expect(fit.waterOn(todayDate()), 0);
    fit.removeWaterSip(sip);
    expect(fit.waterOn(yesterday), 0);
  });

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    final wide = size.width.toInt();

    Future<void> start(WidgetTester tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
    }

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
      }
      expect(tester.takeException(), isNull);
    }

    Future<void> tap(WidgetTester tester, Finder f) async {
      await Scrollable.ensureVisible(tester.element(f.first), alignment: 0.5);
      await tester.pump();
      await tester.tap(f.first);
      await settle(tester);
    }

    Future<void> finish(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    }

    testWidgets('a thali in one go, into the chosen meal, at $wide', (tester) async {
      final sem = tester.ensureSemantics();
      await start(tester);
      fit.goNutritionTab();
      await settle(tester);
      expect(find.text(t.foodAskTitle), findsOneWidget);
      expect(find.text(t.kcalRemaining), findsNothing);
      final other = fit.defaultMeal == Meal.breakfast ? Meal.dinner : Meal.breakfast;
      fit.pickMeal(other);
      await settle(tester);
      await tap(tester, find.text(t.addToMeal(mealInSentence(other))));
      expect(find.text(t.addToMeal(mealInSentence(other))), findsWidgets);

      await tester.enterText(find.byType(TextField), 'daal');
      await settle(tester);
      await tap(tester, find.text('Dal Tadka'));
      final log = find.textContaining(RegExp('^Log '));
      expect(tester.getRect(log).bottom, lessThan(size.height));
      expect(find.text('1 katori'), findsOneWidget);
      expect(find.text(t.per100('g')), findsNothing);
      expect(fit.foodLog, isEmpty);
      await tap(tester, find.byType(TextField));
      tester.view.viewInsets = const FakeViewPadding(bottom: 280);
      await settle(tester);
      expect(tester.getRect(log).bottom, lessThan(size.height - 280));
      tester.view.resetViewInsets();
      await settle(tester);

      await tester.enterText(find.byType(TextField), 'chapathi');
      await settle(tester);
      await tap(tester, find.text('Roti (Chapati)'));
      await tap(tester, find.text('1 piece'));
      await tap(tester, find.text('3'));
      expect(find.text('3 pieces'), findsOneWidget);
      await tap(tester, find.text(t.foodMore));
      expect(find.text(t.per100('g')), findsOneWidget);
      await tester.tap(find.text(titleCase(t.save)));
      await settle(tester);
      expect(find.text('3 pieces'), findsOneWidget);
      await tap(tester, find.byWidgetPredicate((w) => w is Semantics && w.properties.label == t.foodRemoveAdded('Dal Tadka')));
      await tester.tap(log);
      await settle(tester);
      final logged = fit.entriesOn(todayDate());
      expect((logged.single.name, logged.single.meal, logged.single.totalGrams), ('Roti (Chapati)', other, 120));
      expect(find.byType(BottomSheet), findsNothing);
      sem.dispose();
      await finish(tester);
    });

    testWidgets('a huge amount asks first at $wide', (tester) async {
      await start(tester);
      fit.goNutritionTab();
      await settle(tester);
      final at = tester.element(find.byType(NutritionScreen));
      showLogFoodSheet(at, FoodLibrary.byId('a:roti')!.item('en'), Meal.lunch);
      await settle(tester);
      await tap(tester, find.text('1 piece'));
      await tester.enterText(find.byType(TextField), '99999');
      await tap(tester, find.text(t.set));
      expect(find.text('99999 pieces'), findsOneWidget);
      await tester.tap(find.textContaining('Log ·'));
      await settle(tester);
      expect(find.text(t.highTitle), findsNothing);
      expect(find.text(t.foodTooMuch), findsOneWidget);
      expect(fit.foodLog, isEmpty);
      await tester.pump(const Duration(seconds: 6));
      await settle(tester);
      await tap(tester, find.text('99999 pieces'));
      await tester.enterText(find.byType(TextField), '60');
      await tap(tester, find.text(t.set));
      await tester.tap(find.textContaining('Log ·'));
      await settle(tester);
      expect(find.text(t.highTitle), findsOneWidget);
      await tap(tester, find.text(t.wrongFix));
      expect(fit.foodLog, isEmpty);
      await finish(tester);
    });

    testWidgets('My plan shows every question at $wide', (tester) async {
      await start(tester);
      fit.goPlan();
      await settle(tester);
      Future<void> next() => tap(tester, find.text(t.epNext));
      await tap(tester, find.text(t.epGoalHealthy));
      expect(find.text(t.epGoalQ), findsOneWidget);
      await next();
      expect(find.text(t.epYouNew), findsOneWidget);
      expect(find.text(t.epNext), findsNothing);
      expect(find.text('28'), findsNothing);
      await tap(tester, find.text(t.female));
      expect(fit.bodyKnown, isFalse);
      for (final label in [t.ageLabel, t.heightLabel, t.weightLabel]) {
        await tap(tester, find.text(sentenceCase(label)));
        if (label == t.ageLabel) await tester.enterText(find.byType(TextField).last, '1995');
        await tap(tester, find.text(t.set));
        if (label == t.ageLabel) await tap(tester, find.text('OK'));
      }
      expect(fit.bodyKnown, isFalse);
      await next();
      expect(fit.bodyKnown, isTrue);
      expect(fit.bodyweight, hasLength(1));
      await tap(tester, find.text(t.epMoveLight));
      expect(find.text(t.epMoveQ), findsOneWidget);
      await next();
      expect(find.text(t.epTrainQ), findsOneWidget);
      await next();
      await tap(tester, find.text(t.epStyleVegetarian));
      expect(find.text(t.epStyleQ), findsOneWidget);
      await next();
      await tap(tester, find.text(t.epFactNone));
      await tap(tester, find.text(t.epSeePlan));
      await tap(tester, find.text(t.epUse));
      expect(fit.energyPlan, isNotNull);
      fit.goNutritionTab();
      await settle(tester);
      expect(find.textContaining('${t.epGoalHealthy}, '), findsOneWidget);
      await finish(tester);
    });

    testWidgets('weight can be typed and moved to another day at $wide', (tester) async {
      fit.updateProfile(sex: 'female');
      await start(tester);
      final at = tester.element(find.byType(Scaffold).first);
      showLogBodyweightSheet(at);
      await settle(tester);
      await tap(tester, find.widgetWithText(PickChip, t.nutritionYesterday));
      await tester.tap(find.byIcon(PhosphorIconsBold.pencilSimple).last);
      await settle(tester);
      await tester.enterText(find.byType(TextField).last, '300');
      await tap(tester, find.text(t.set));
      await tap(tester, find.text(titleCase(t.save)));
      expect(find.text(t.highTitle), findsOneWidget);
      await tap(tester, find.text(t.wrongFix));
      expect(fit.bodyweight, isEmpty);
      await tester.tap(find.byIcon(PhosphorIconsBold.pencilSimple).last);
      await settle(tester);
      await tester.enterText(find.byType(TextField).last, '62.4');
      await tap(tester, find.text(t.set));
      await tap(tester, find.text(titleCase(t.save)));
      expect(fit.bodyweight.single.kg, 62.4);
      expect(dayOf(fit.bodyweight.single.date), shiftDays(todayDate(), -1));
      await finish(tester);
    });

    testWidgets('one tap on water, hold for the sheet at $wide', (tester) async {
      final sem = tester.ensureSemantics();
      await start(tester);
      fit.goHome();
      await settle(tester);
      final pill = find.text('+${fit.waterLabel(250)}');
      final tile = pill.evaluate().isEmpty ? find.text(sentenceCase(t.waterLabel)) : pill;
      await tap(tester, tile);
      expect(fit.waterOn(todayDate()), 250);
      expect(find.text(t.undo), findsOneWidget);
      await tester.tap(find.text(t.undo));
      await settle(tester);
      expect(fit.waterOn(todayDate()), 0);
      await tester.longPress(tile);
      await settle(tester);
      expect(find.text(t.waterDailyGoal), findsOneWidget);
      sem.dispose();
      await finish(tester);
    });
  }

}
