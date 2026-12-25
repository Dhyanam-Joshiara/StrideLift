import 'dart:async' show unawaited;
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/food_pack.dart';
import 'package:gymmane/models/insights.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/pack_lookup.dart';
import 'package:gymmane/services/report_content.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const code = '8901719110849';

FoodItem noProtein() => readPack({
      'status': 1,
      'product': {
        'product_name': 'Oat bar',
        'quantity': '50 g',
        'product_quantity': 50,
        'product_quantity_unit': 'g',
        'nutriments': {'energy-kcal_100g': 400, 'carbohydrates_100g': 60, 'fat_100g': 10},
      },
    }, code)
        .food!;

const egg = FoodItem(id: 'f1', name: 'Egg', grams: 100, macros: Macros(kcal: 150, protein: 13, carbs: 1, fat: 10));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() => FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync()));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.setNutritionGoals(const NutritionGoals(kcal: 2000, protein: 100, carbs: 250, fat: 70));
    PackLookup.instance = PackLookup(client: MockClient((_) async => http.Response('{"status":0}', 404)));
  });

  void ate(int daysAgo, {bool pack = true}) {
    fit.setNutritionDay(shiftDays(todayDate(), -daysAgo));
    fit.keepPack(noProtein());
    fit.logFood(egg, meal: Meal.lunch);
    if (pack) fit.logFood(noProtein(), servings: 0.5, meal: Meal.lunch);
    fit.setNutritionDay(todayDate());
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  BuildContext ctx(WidgetTester tester) => tester.element(find.byType(Scaffold).first);

  Future<void> open(WidgetTester tester, {Size size = const Size(393, 852), double text = 1}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    fit.goNutritionTab();
    fit.pickMeal(Meal.lunch);
    await settle(tester);
  }

  Future<void> tap(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f.last);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(f.last);
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 15));
  }

  test('copy as text says what is not known', () {
    ate(0);
    final text = dayMarkdown(todayDate(), full: false);
    expect(text, contains('P 13+'));
    expect(text, contains('Oat bar · 50 g · 200 kcal · P ? · C 30 · F 5 g'));
  });

  test('a week average leaves out days without a value', () {
    final monday = fit.weekStartOf(todayDate());
    fit.setNutritionDay(monday);
    fit.logFood(egg, servings: 8, meal: Meal.lunch);
    fit.setNutritionDay(shiftDays(monday, 0));
    expect(fit.weekNutrition(monday)!.protein, 104);
    fit.logFood(noProtein(), meal: Meal.lunch);
    expect(fit.weekNutrition(monday)!.proteinMet, 1);
  });

  test('Health Connect gets no zero for a value that is not known', () {
    final e = fit.logFood(noProtein(), servings: 0.5, meal: Meal.lunch);
    final record = NutritionState.hcFoodRecord(e);
    expect(record['kcal'], 200);
    for (final k in ['protein', 'fiber', 'sugar', 'sodium', 'sat']) {
      expect(record.containsKey(k), isFalse, reason: k);
    }
  });

  test('the gap stays with the entry, in dishes, backups and the sync, when the pack is gone', () {
    ate(0);
    final dish = fit.saveRecipe('Breakfast', fit.entriesOn(todayDate()))!;
    expect(dish.perServing.missing, containsAll(['p', 'fi', 'su', 'na', 'sa']));
    fit.logRecipe(dish, meal: Meal.dinner);
    fit.packs.clear();
    final saved = (jsonDecode(jsonEncode(fit.toJson())) as Map).cast<String, dynamic>();
    fit.resetAllData();
    expect(fit.tryApplyBackup(mergeStates(fit.toJson(), saved, incomingNewer: true)), isTrue);
    final logged = fit.entriesOn(todayDate());
    expect(logged.where((e) => e.per.missing.contains('p')), hasLength(2));
    expect(fit.gapsOn(todayDate()), {'p'});
    expect(fit.recipes.single.perServing.missing, contains('p'));
    expect(fit.gramsOf(fit.totalOn(todayDate()), 'p'), '26+');
    expect(fit.gramsOf(logged.firstWhere((e) => e.name == 'Oat bar').total, 'p'), '?');
  });

  test('older apps still read the numbers next to the new mark', () {
    final j = fit.entryFor(noProtein()).toJson()['m'] as Map;
    expect({for (final k in ['k', 'c', 'f']) k: j[k]}, {'k': 400, 'c': 60, 'f': 10});
    expect(j['mi'], contains('p'));
    expect(j.containsKey('p'), isFalse);
    expect(Macros.fromJson({'k': 1, 'mi': 'x'}).missing, isEmpty);
    expect(Macros.fromJson({'k': 1, 'mi': [1, 'zz', 'p']}).missing, {'p'});
  });

  test('advice and averages do not call such a day low', () {
    for (var i = 1; i <= 10; i++) {
      ate(i);
      fit.setNutritionDay(shiftDays(todayDate(), -i));
      fit.logFood(egg, servings: 8, meal: Meal.dinner);
    }
    fit.setNutritionDay(todayDate());
    expect(fit.insights.where((i) => i.kind == InsightKind.protein), isEmpty);
    final r = fit.rangeReport(shiftDays(todayDate(), -9), todayDate());
    expect(r.food!.unknown, contains('p'));
    expect(r.food!.kcal, closeTo(1550, 1));
    final csv = fit.reportNutritionCsv(r).split('\n');
    expect(csv.first, 'date,kcal,protein_g,carbs_g,fat_g,fiber_g,water_ml,foods,at_least');
    expect(csv[1], endsWith('protein_g fiber_g'));
    expect(fit.mealAiTargets(Meal.lunch, day: false).leftProtein, 100);
    ate(0);
    expect(fit.mealAiTargets(Meal.lunch, day: false).leftProtein, 0);
  });

  test('new numbers go only where the person agrees, and hand-made values stay', () {
    ate(0);
    ate(1);
    final before = noProtein();
    final dish = fit.saveRecipe('Mix', [fit.entryFor(egg), fit.entryFor(before, servings: 0.5)])!;
    fit.logRecipe(dish, meal: Meal.dinner);
    final edited = fit.logFood(before, meal: Meal.snacks);
    fit.editEntryValues(edited.id, name: 'Oat bar', per: const Macros(kcal: 500, carbs: 60, fat: 10, missing: {'p'}));
    final now = fit.saveFood(name: 'Oat bar', code: code, grams: 100, macros: before.macros.lacking(const {}) + const Macros(protein: 8));
    final all = [now, before, ...fit.numbersBefore(code)];
    expect(fit.useNumbers({now.id, before.id}, now, before: all, dry: true), 5);
    expect(fit.totalOn(todayDate()).knows('p'), isFalse);
    final back = fit.rememberNumbers();
    fit.useNumbers({now.id, before.id}, now, before: all);
    final total = fit.totalOn(todayDate());
    expect(total.knows('p'), isTrue);
    expect(total.protein, closeTo(13 + 4 + 13 + 4 + 8, 0.01));
    expect(fit.foodLog.firstWhere((e) => e.id == edited.id).per.kcal, 500);
    expect(fit.recipes.single.perServing.protein, closeTo(17, 0.01));
    back();
    expect(fit.totalOn(todayDate()).knows('p'), isFalse);
    expect(fit.recipes.single.perServing.knows('p'), isFalse);
  });

  testWidgets('the day says it once, and filling the number in updates what was logged', (tester) async {
    ate(1);
    ate(0);
    await open(tester);
    await tester.scrollUntilVisible(find.textContaining('+ means at least'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('+ means at least'), findsOneWidget);
    await tap(tester, find.textContaining('+ means at least'));
    expect(find.text(t.gapTitle), findsOneWidget);
    await tap(tester, find.text('Oat bar'));
    await tester.enterText(find.byType(EditableText).at(2), '8');
    await tap(tester, find.text(titleCase(t.save)));
    expect(find.text(t.packUpdateTitle), findsOneWidget);
    expect(find.text(t.packUpdateBody(2)), findsOneWidget);
    await tap(tester, find.text(t.packUpdateYes));
    expect(fit.totalOn(todayDate()).protein, closeTo(17, 0.01));
    expect(fit.gapsOn(todayDate()), isEmpty);
    expect(fit.gapsOn(shiftDays(todayDate(), -1)), isEmpty);
    expect(find.textContaining('+ means at least'), findsNothing);
    await close(tester);
  });

  testWidgets('the diary row and the meal show no plain zero', (tester) async {
    ate(0);
    await open(tester, size: const Size(393, 1600));
    expect(find.textContaining('P ?', findRichText: true), findsOneWidget);
    expect(find.textContaining('P 13+'), findsOneWidget);
    await close(tester);
  });

  for (final text in [1.3, 1.6]) {
    testWidgets('small phone with text $text', (tester) async {
      await tester.runAsync(() async {
        for (final f in jsonDecode(await rootBundle.loadString('FontManifest.json')) as List) {
          final loader = FontLoader(f['family'] as String);
          for (final a in f['fonts'] as List) {
            loader.addFont(rootBundle.load(a['asset'] as String));
          }
          await loader.load();
        }
      });
      fit.setTracker(Tracker.fiber, true);
      fit.setTracker(Tracker.sugarSodium, true);
      fit.setTracker(Tracker.fats, true);
      ate(1);
      ate(0);
      final dish = fit.saveRecipe('Oat breakfast', fit.entriesOn(todayDate()))!;
      await open(tester, size: const Size(320, 640), text: text);
      final list = find.byType(Scrollable).first;
      for (var i = 0; i < 12; i++) {
        await tester.drag(list, const Offset(0, -300), warnIfMissed: false);
        await tester.pump(const Duration(milliseconds: 200));
      }
      Future<void> back() async {
        Navigator.of(ctx(tester)).popUntil((r) => r.isFirst);
        await settle(tester);
      }

      unawaited(showRecipeSheet(ctx(tester), dish, Meal.lunch));
      await settle(tester);
      expect(find.textContaining('+ means at least', findRichText: true), findsNWidgets(2), reason: 'the day bar and the dish');
      await tap(tester, find.textContaining('+ means at least', findRichText: true).last);
      await back();
      unawaited(showWeekSheet(ctx(tester)));
      await settle(tester);
      await back();
      unawaited(showEntrySheet(ctx(tester), fit.entriesOn(todayDate()).last));
      await settle(tester);
      await back();
      unawaited(showTrackersSheet(ctx(tester)));
      await settle(tester);
      expect(find.text(t.packSection), findsOneWidget);
      await close(tester);
    });
  }

  testWidgets('a pack counted by the bar or by the glass reads naturally', (tester) async {
    fit.keepPack(readPack({
      'status': 1,
      'product': {
        'product_name': 'Protein bar',
        'serving_size': '1 bar',
        'nutriments': {'energy-kcal_serving': 200, 'proteins_serving': 20},
      },
    }, '96385074')
        .food!);
    fit.keepPack(readPack({
      'status': 1,
      'product': {
        'product_name': 'Mango drink',
        'quantity': '2 l',
        'serving_size': '250 ml',
        'nutriments': {'energy-kcal_100g': 50},
      },
    }, '4006381333931')
        .food!);
    await open(tester, size: const Size(393, 1200));
    for (final (number, one, two) in [('96385074', '1 bar', '2 bars'), ('4006381333931', '250 ml', '500 ml')]) {
      unawaited(openPack(ctx(tester), number, Meal.lunch));
      await settle(tester);
      expect(find.text(one), findsOneWidget);
      await tap(tester, find.text('2'));
      expect(find.text(two), findsOneWidget);
      Navigator.of(ctx(tester)).popUntil((r) => r.isFirst);
      await settle(tester);
    }
    await close(tester);
  });

  testWidgets('scanned packs say what really happened, with the day', (tester) async {
    fit.waitForCode('5000112637922', why: 'offline');
    fit.waitForCode('4006381333931', why: 'damaged');
    fit.waitForCode('96385074', why: WaitingCode.unknownWhy);
    fit.waitForCode('0036000291452', why: 'many');
    await open(tester);
    showAddFoodSheet(ctx(tester), Meal.lunch);
    await settle(tester);
    expect(find.textContaining(t.packWaitDamaged), findsNothing, reason: 'folded until opened');
    await tester.tap(find.textContaining(t.packWaitTitle));
    await settle(tester);
    for (final x in [t.packWaitOffline, t.packWaitDamaged, t.packWaitUnknown, t.packWaitMany]) {
      expect(find.text('${t.nutritionToday} · $x'), findsOneWidget, reason: x);
    }
    await close(tester);
  });

  testWidgets('the week card says why a day is left out', (tester) async {
    final bar = fit.saveFood(name: 'Mystery Bar', grams: 40, macros: const Macros(carbs: 20, fat: 5), missing: {'k', 'p'});
    fit.logFood(bar, servings: 1, meal: Meal.snacks);
    await open(tester);
    final note = find.text(t.gapAverage('${t.kcalLabel.toLowerCase()}, ${t.macroProtein.toLowerCase()}'));
    await tester.scrollUntilVisible(note, 300, scrollable: find.byType(Scrollable).first, maxScrolls: 60);
    expect(note, findsOneWidget);
    expect(tester.takeException(), isNull);
    await close(tester);
  });
}
