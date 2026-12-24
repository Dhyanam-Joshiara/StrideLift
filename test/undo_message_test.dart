import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/liquid_notch.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _pixel = 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';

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
  });

  Future<void> settle(WidgetTester tester, [int n = 5]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  testWidgets('a message shows from the context of the navigator itself', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SizedBox())));
    final host = tester.state<NavigatorState>(find.byType(Navigator)).context;
    showNotchToast(host, 'Gone', action: 'Undo', onTap: () {}, sound: false);
    await settle(tester);
    expect(find.text('Gone'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    await tester.pump(const Duration(seconds: 12));
    await settle(tester);
  });

  testWidgets('a message still shows when its page has closed', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Center(child: Text('page')))));
    final old = tester.element(find.text('page'));
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: SizedBox())));
    expect(old.mounted, isFalse);
    showNotchToast(old, 'Late news', sound: false);
    await settle(tester);
    expect(find.text('Late news'), findsOneWidget);
    await tester.pump(const Duration(seconds: 12));
    await settle(tester);
  });

  testWidgets('with nowhere to show it, a message fails loudly', (tester) async {
    await tester.pumpWidget(const SizedBox());
    expect(() => showNotchToast(tester.element(find.byType(SizedBox)), 'Lost', sound: false), throwsFlutterError);
  });

  testWidgets('clear meal can be undone, with photo and note', (tester) async {
    final dir = Directory.systemTemp.createTempSync('meal');
    addTearDown(() => dir.deleteSync(recursive: true));
    MediaStore.directory = dir.path;
    addTearDown(() => MediaStore.directory = null);
    File('${dir.path}/plate.png').writeAsBytesSync(base64Decode(_pixel));

    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    fit.nutritionDay = todayDate();
    for (final slug in ['banana', 'roti']) {
      fit.logFood(FoodLibrary.byId('a:$slug')!.item('en'), meal: Meal.lunch);
    }
    fit.saveMemo(todayDate(), Meal.lunch, photo: 'plate.png', note: 'At home', minute: 780);
    fit.pickMeal(Meal.lunch);
    final ids = {for (final e in fit.foodLog) e.id};
    fit.goNutritionTab();
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    showMealMenu(tester.element(find.byType(Scaffold).first), Meal.lunch, fit.entriesOn(todayDate()));
    await settle(tester);
    await tester.ensureVisible(find.text(t.mealClear));
    await tester.pump();
    await tester.runAsync(() async {
      await tester.tap(find.text(t.mealClear));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    expect(fit.foodLog, isEmpty);
    expect(fit.mealMemos, isEmpty);
    expect(File('${dir.path}/plate.png').existsSync(), isFalse);
    await settle(tester);
    expect(find.text(t.mealCleared), findsOneWidget);
    await tester.runAsync(() async {
      await tester.tap(find.text(t.undo));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await settle(tester);
    expect({for (final e in fit.foodLog) e.id}, ids);
    final memo = fit.memoOn(todayDate(), Meal.lunch)!;
    expect((memo.photo, memo.note, memo.minute), ('plate.png', 'At home', 780));
    expect(File('${dir.path}/plate.png').existsSync(), isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  });
}
