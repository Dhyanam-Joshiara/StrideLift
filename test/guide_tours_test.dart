import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/tips.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/app_updater.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const sizes = [(320.0, 640.0), (360.0, 780.0)];

  setUpAll(() async {
    final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final family in manifest) {
      final loader = FontLoader(family['family'] as String);
      for (final font in family['fonts'] as List) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = true;
    fit.setLanguage('en');
    Guide.instance = Guide();
    AppUpdater.instance = AppUpdater(repo: 'https://github.com/someone/app');
  });

  Guide fresh() => Guide.instance = Guide()
    ..init()
    ..markNews();

  Future<void> open(WidgetTester tester, Size size) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
    await tester.pumpWidget(const GymManeApp());
  }

  Future<void> settle(WidgetTester tester, [int times = 12]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 3));
    await tester.pump(const Duration(minutes: 3));
  }

  Future<List<String>> walk(WidgetTester tester, String section) async {
    final titles = [for (final x in kTips) if (x.kind == TipKind.tour && x.tour == section) x.title()];
    final seen = <String>[];
    for (var i = 0; i < 8; i++) {
      final now = titles.where((x) => find.text(x).evaluate().isNotEmpty).toList();
      if (find.text(t.tipsNext).evaluate().isEmpty && find.text(t.tipsGotIt).evaluate().isEmpty) break;
      seen.addAll(now.where((x) => !seen.contains(x)));
      expect(tester.takeException(), isNull, reason: '$section $now');
      final next = find.text(t.tipsNext);
      await tester.tap(next.evaluate().isNotEmpty ? next : find.text(t.tipsGotIt));
      await settle(tester, 6);
    }
    return seen;
  }

  final go = <String, void Function()>{
    'food': () => fit.goNutritionTab(),
    'progress': () => fit.goProgress(),
    'profile': () => fit.goSettings(),
  };

  for (final (w, h) in sizes) {
    for (final entry in go.entries) {
      testWidgets('${entry.key} tour runs once at ${w.toInt()}', (tester) async {
        final handle = tester.ensureSemantics();
        fresh();
        await open(tester, Size(w, h));
        await settle(tester, 4);
        entry.value();
        await settle(tester);
        expect(find.text(t.tipsSkipAll), findsOneWidget);
        final seen = await walk(tester, entry.key);
        expect(seen.length, greaterThanOrEqualTo(entry.key == 'progress' ? 2 : 3), reason: '$seen');
        expect(Guide.instance.due(entry.key), isFalse);
        fit.goHome();
        await settle(tester, 4);
        entry.value();
        await settle(tester);
        expect(find.text(t.tipsSkip), findsNothing);
        expect((Guide.instance..init()).due(entry.key), isFalse);
        handle.dispose();
        await close(tester);
      });
    }

    testWidgets('the + tour works inside the sheet at ${w.toInt()}', (tester) async {
      final handle = tester.ensureSemantics();
      fresh();
      await open(tester, Size(w, h));
      await settle(tester, 4);
      showAddSheet(tester.element(find.byType(Scaffold).first));
      await settle(tester);
      expect(find.text(t.tourAddDayTitle), findsOneWidget);
      final seen = await walk(tester, 'add');
      expect(seen, [t.tourAddDayTitle, t.tourAddWorkoutTitle, t.tourAddLogTitle, t.tourAddRunTitle]);
      expect(find.byType(AddSheet), findsOneWidget);
      expect(Guide.instance.due('add'), isFalse);
      await close(tester);
      handle.dispose();
    });
  }

  testWidgets('skip ends one tour, skip all ends every tour', (tester) async {
    fresh();
    await open(tester, const Size(360, 780));
    fit.goNutritionTab();
    await settle(tester);
    await tester.tap(find.text(t.tipsSkip));
    await settle(tester);
    expect((Guide.instance.due('food'), Guide.instance.due('progress')), (false, true));
    fit.goProgress();
    await settle(tester);
    expect(find.text(t.tipsSkip), findsOneWidget);
    expect(find.text(t.tipsSkipAll), findsNothing);
    await tester.tap(find.text(t.tipsSkip));
    await settle(tester);
    Guide.instance.toured.clear();
    fit.goSettings();
    await settle(tester);
    await tester.tap(find.text(t.tipsSkipAll));
    await settle(tester);
    expect(kTourSections.any(Guide.instance.due), isFalse);
    await close(tester);
  });

  testWidgets('back ends the + tour and keeps the sheet', (tester) async {
    fresh();
    await open(tester, const Size(360, 780));
    showAddSheet(tester.element(find.byType(Scaffold).first));
    await settle(tester);
    expect(find.text(t.tipsSkip), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text(t.tipsSkip), findsNothing);
    expect(find.byType(AddSheet), findsOneWidget);
    expect(Guide.instance.due('add'), isFalse);
    await close(tester);
  });

  testWidgets('no tour during a workout, and a replay brings one back', (tester) async {
    fresh()
      ..skipAllTours()
      ..replay('progress');
    fit.startMuscles(const ['chest']);
    fit.startSession();
    await open(tester, const Size(360, 780));
    fit.goProgress();
    await settle(tester);
    expect(find.text(t.tipsSkip), findsNothing);
    fit.discardSession();
    fit.goProgress();
    await settle(tester);
    expect(find.text(t.tourProgressDaysTitle), findsOneWidget);
    expect(find.text(t.tipsSkipAll), findsNothing);
    fit.goHome();
    await settle(tester);
    expect(find.text(t.tipsSkip), findsNothing);
    expect(Guide.instance.due('progress'), isTrue, reason: 'leaving the page is not skipping');
    await close(tester);
  });

  testWidgets('without animations the Food tour still lands on each step', (tester) async {
    fresh();
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    await open(tester, const Size(320, 640));
    fit.goNutritionTab();
    await settle(tester);
    expect((await walk(tester, 'food')).length, 4);
    await close(tester);
  });

  test('what is toured is saved, and reset forgets it', () {
    final g = fresh()..finishTour('food');
    expect(g.toured, {'food'});
    expect((Guide()..init()).due('food'), isFalse);
    fit.resetAllData();
    expect(Guide.instance.toured, isEmpty);
  });
}
