import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

LibraryFood food(String slug) => FoodLibrary.byId('a:$slug')!;

List<String> found(String q) => [for (final f in FoodLibrary.search(q, 'en')) f.slug];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final List<String> added;

  setUpAll(() {
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
    added = [
      for (final line in File('tools/indian_foods/spices_sources.tsv').readAsStringSync().trim().split('\n').skip(1))
        line.split('\t').first.substring(2),
    ];
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  test('every added food has a source, values that add up, a picture and a portion', () {
    expect(added.length, greaterThan(35));
    for (final slug in added) {
      final f = food(slug);
      final m = f.per100;
      expect(File(f.asset).existsSync(), isTrue, reason: slug);
      expect(f.portion, isNotNull, reason: slug);
      expect(f.portionGrams, greaterThan(0), reason: slug);
      expect(m.protein + m.carbs + m.fat, lessThanOrEqualTo(100.5), reason: slug);
      expect(m.fiber, lessThanOrEqualTo(m.carbs + 0.1), reason: slug);
      final low = 4 * m.protein + 4 * (m.carbs - m.fiber) + 9 * m.fat;
      expect(m.kcal, inInclusiveRange(low * 0.85 - 10, (low + 4 * m.fiber) * 1.15 + 10), reason: slug);
    }
  });

  test('salt and salted mixes show their sodium', () {
    expect(food('salt').per100.sodium, 38758);
    expect(food('black-salt').per100.sodium, 36250);
    for (final slug in ['chaat-masala', 'chole-masala', 'meat-masala', 'tandoori-masala', 'all-purpose-masala', 'pani-puri-masala']) {
      expect(food(slug).per100.sodium, greaterThan(2500), reason: slug);
    }
    expect(food('garam-masala').per100.sodium, lessThan(200));
  });

  test('no two foods share a name', () {
    final seen = <String, String>{};
    for (final f in FoodLibrary.foods) {
      final name = foldText(f.names['en']!);
      expect(seen[name], isNull, reason: '${f.id} and ${seen[name]}');
      seen[name] = f.id;
    }
  });

  test('Indian names find them', () {
    const words = {
      'namak': 'salt',
      'jeera': 'cumin',
      'haldi': 'turmeric',
      'lal mirch': 'cayenne-pepper',
      'adrak': 'ginger-root',
      'lehsun': 'garlic',
      'hari mirch': 'green-chili',
      'kadi patta': 'curry-leaves',
      'dhania patta': 'cilantro',
      'pudina': 'fresh-mint',
      'imli': 'tamarind',
      'rai': 'mustard-seeds',
      'elaichi': 'green-cardamom',
      'laung': 'whole-cloves',
      'dalchini': 'cinnamon',
      'saunf': 'fennel-seeds',
      'khus khus': 'poppy-seeds',
      'kala namak': 'black-salt',
      'sendha namak': 'pink-himalayan-salt',
      'heeng': 'hing',
      'gur': 'jaggery',
      'atta': 'whole-grain-wheat-flour',
      'besan': 'chickpea-flour',
      'mawa': 'khoya',
      'हल्दी': 'turmeric',
      'नमक': 'salt',
      'हींग': 'hing',
    };
    for (final e in words.entries) {
      expect(found(e.key).take(3), contains(e.value), reason: e.key);
    }
  });

  test('every added food is found by its own name', () {
    for (final slug in added) {
      expect(found(food(slug).names['en']!).take(3), contains(slug), reason: slug);
    }
  });

  test('dishes come before spices', () {
    final hits = FoodLibrary.search('masala', 'en');
    expect(hits.first.slug, 'masala-dosa');
    expect(hits.lastIndexWhere((f) => f.cat == FoodCat.indian),
        lessThan(hits.indexWhere((f) => f.cat == FoodCat.spice)));
    expect(found('garam masala').first, 'garam-masala');
    expect(found('salt').first, 'salt');
  });

  test('a recipe with spices adds up', () {
    FoodEntry one(String slug) {
      final f = food(slug).item('en');
      return fit.entryFor(f, servings: f.portionGrams / f.grams);
    }

    final dal = food('toor-dal').item('en');
    final r = fit.saveRecipe('Home dal', [fit.entryFor(dal, servings: 0.6), one('salt'), one('turmeric'), one('hing')])!;
    expect(r.total.kcal, closeTo(343 * 0.6 + 312 * 0.03 + 332 * 0.003, 0.5));
    expect(r.total.sodium, closeTo(17 * 0.6 + 38758 * 0.06 + 27 * 0.03, 1));
  });

  Future<void> openEditor(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    fit.goNutritionTab();
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    showDishEditor(tester.element(find.byType(Scaffold).first), meal: Meal.lunch);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 400));
    }
  }

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('spices are added with taps at ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
      await openEditor(tester, size);
      expect(tester.takeException(), isNull);
      Finder chip(String label) => find.bySemanticsLabel(label);
      final list = find.descendant(of: find.byType(ListView).last, matching: find.byType(Scrollable)).first;
      final position = tester.state<ScrollableState>(list).position;
      Future<void> press(String label) async {
        position.jumpTo(0);
        await tester.pump(const Duration(milliseconds: 100));
        for (var i = 0; i < 40 && chip(label).hitTestable().evaluate().isEmpty; i++) {
          position.jumpTo((position.pixels + 40).clamp(0, position.maxScrollExtent));
          await tester.pump(const Duration(milliseconds: 100));
        }
        if (tester.getRect(chip(label)).top < tester.getRect(list).top) {
          await tester.ensureVisible(chip(label));
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(tester.getSize(chip(label)).height, greaterThanOrEqualTo(44));
        await tester.tap(chip(label));
        await tester.pump(const Duration(milliseconds: 500));
      }

      for (final name in ['Salt', 'Turmeric', 'Hing (Asafoetida)']) {
        await press(name);
      }
      await press('Salt · ¼ tsp');
      expect(chip('Salt · ½ tsp'), findsOneWidget);
      expect(chip('Turmeric · ½ tsp'), findsOneWidget);
      expect(chip('Hing (Asafoetida) · 1 pinch'), findsOneWidget);
      expect(find.text(t.spicesHint, skipOffstage: false), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
