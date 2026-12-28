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
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _first = {
  'rice': 'steamed-rice',
  'cooked rice': 'steamed-rice',
  'plain rice': 'steamed-rice',
  'boiled rice': 'steamed-rice',
  'white rice': 'steamed-rice',
  'chawal': 'steamed-rice',
  'brown rice': 'steamed-brown-rice',
  'dal': 'plain-dal',
  'cooked dal': 'plain-dal',
  'toor dal': 'plain-dal',
  'masoor dal': 'masoor-dal',
  'boiled egg': 'boiled-egg',
  'egg': 'boiled-egg',
  'eggs': 'boiled-egg',
  'anda': 'boiled-egg',
  'potato': 'boiled-potato',
  'boiled potato': 'boiled-potato',
  'chicken': 'cooked-chicken-breast',
  'grilled chicken': 'cooked-chicken-breast',
  'chicken breast': 'cooked-chicken-breast',
  'pasta': 'cooked-pasta',
  'oats': 'cooked-oats',
  'quinoa': 'cooked-quinoa',
  'chickpeas': 'boiled-chickpeas',
  'boiled chana': 'boiled-chickpeas',
  'chole': 'chole',
  'rajma': 'rajma',
  'kidney beans': 'boiled-kidney-beans',
  'lentils': 'boiled-lentils',
  'poha': 'poha',
  'roti': 'roti',
  'chapati': 'roti',
  'milk': 'whole-milk',
  'curd': 'dahi',
  'tea': 'masala-chai',
  'chai': 'masala-chai',
  'capsicum': 'red-bell-pepper',
  'shimla mirch': 'red-bell-pepper',
  'haldee': 'turmeric',
  'mace': 'mace',
  'achar': 'lemon-pickle',
  'mango pickle': 'mango-pickle',
  'lauki': 'bottle-gourd',
  'ghiya': 'bottle-gourd',
  'karela': 'bitter-gourd',
  'turai': 'ridge-gourd',
  'parwal': 'pointed-gourd',
  'arbi': 'taro-root',
  'methi': 'fenugreek-leaves',
  'moringa': 'moringa-leaves',
  'coconut water': 'coconut-water',
  'nariyal pani': 'coconut-water',
  'toned milk': 'toned-milk',
  'chai patti': 'tea-leaves',
  'murmura': 'puffed-rice',
  'namkeen': 'namkeen-mix',
  'bhujia': 'bhujia',
  'rusk': 'rusk',
  'amla': 'amla',
  'chikoo': 'chikoo',
  'sitaphal': 'custard-apple',
  'sabja': 'sabja-seeds',
  'salt': 'salt',
  'sugar': 'sugar',
  'banana': 'banana',
  'paneer': 'paneer',
};

const _cooking = {
  'rice': 'rice',
  'toor dal': 'toor-dal',
  'moong dal': 'moong-dal',
  'chickpeas': 'chickpeas',
  'rajma': 'kidney-bean',
  'potato': 'potato',
  'egg': 'egg',
  'chicken breast': 'chicken-breast',
  'pasta': 'pasta',
  'oats': 'oats',
  'sooji': 'semolina-flour',
  'poha': 'flattened-rice',
  'quinoa': 'quinoa',
  'kathal': 'green-jackfruit',
};

const _indianOils = {'mustard-oil', 'groundnut-oil', 'sunflower-oil', 'vegetable-oil', 'coconut-oil'};

List<String> found(String q, {bool cooking = false}) =>
    [for (final f in FoodLibrary.search(q, 'en', uncookedFirst: cooking)) f.slug];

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
  });

  test('everyday words find what people eat first', () {
    expect(_first.length, greaterThan(40));
    final wrong = {
      for (final e in _first.entries)
        if (found(e.key).firstOrNull != e.value) e.key: found(e.key).take(4).toList(),
    };
    expect(wrong, isEmpty);
  });

  test('inside a dish the uncooked food comes first', () {
    final wrong = {
      for (final e in _cooking.entries)
        if (found(e.key, cooking: true).firstOrNull != e.value) e.key: found(e.key, cooking: true).take(4).toList(),
    };
    expect(wrong, isEmpty);
  });

  test('uncooked foods say so and wait behind the ready ones', () {
    for (final q in ['rice', 'dal', 'pasta', 'chicken', 'egg', 'oats', 'potato', 'rajma', 'sooji', 'poha']) {
      final hits = FoodLibrary.search(q, 'en');
      final word = RegExp('\\b$q\\b', caseSensitive: false);
      final ready = hits.lastIndexWhere((f) => !f.uncooked && f.cat == FoodCat.indian && word.hasMatch(f.names['en']!));
      final raw = hits.indexWhere((f) => f.uncooked);
      expect(raw, greaterThan(-1), reason: q);
      expect(raw, greaterThan(ready), reason: q);
    }
    for (final f in FoodLibrary.foods) {
      if (f.cookedYield > 0 && (f.cat == FoodCat.grain || (f.cat == FoodCat.legume && f.slug != 'fava-in-pod-bean'))) {
        expect(f.uncooked, isTrue, reason: f.slug);
      }
    }
    final cookedRice = fit.entryFor(FoodLibrary.byId('a:rice')!.item('en'), servings: 0.6, cooked: true);
    expect(cookedRice.name, 'Rice');
  });

  test('the oils of an Indian kitchen come first', () {
    expect(found('oil').take(5).toSet(), _indianOils);
    expect(found('tel').take(4).toSet().difference(_indianOils), isEmpty);
  });

  test('yogurt comes in a katori', () {
    for (final slug in ['yogurt', 'plain-yogurt', 'greek-yogurt', 'dahi']) {
      expect(FoodLibrary.byId('a:$slug')!.portion, PortionKind.bowl, reason: slug);
    }
  });

  testWidgets('a search offers a new food with the typed name', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    fit.goNutritionTab();
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    showAddFoodSheet(tester.element(find.byType(Scaffold).first), Meal.lunch);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
    await tester.enterText(find.byType(TextField), 'Zzqqx stew');
    await tester.pump(const Duration(milliseconds: 300));
    final button = find.widgetWithText(PrimaryButton, t.createFoodNamed('Zzqqx stew'));
    expect(button, findsOneWidget);
    await tester.enterText(find.byType(TextField), 'gulab');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t.createFoodNamed('gulab'), skipOffstage: false), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Zzqqx stew');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(button);
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(find.text(t.newFood), findsWidgets);
    expect(find.widgetWithText(TextField, 'Zzqqx stew'), findsWidgets);
    expect(tester.widget<TextField>(find.byType(TextField).last).controller!.text, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });
}
