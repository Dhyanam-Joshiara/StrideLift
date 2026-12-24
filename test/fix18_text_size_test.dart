import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    fit.onboarded = true;
    setAppLanguage('en');
    final now = DateTime.now();
    for (final d in [2, 4, 9]) {
      fit.sessions.add(LoggedSession(now.subtract(Duration(days: d)), 3600, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 60)]),
      ]));
    }
    final id = fit.createRoutine('Back and arms day with a long name');
    fit.toggleRoutineExercise(id, 'EIeI8Vf');
  });

  Future<double> shown(WidgetTester tester, double phone, String size) async {
    fit.setTextSize(size);
    tester.platformDispatcher.textScaleFactorTestValue = phone;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));
    final scale = MediaQuery.textScalerOf(tester.element(find.byType(Scaffold).first)).scale(100) / 100;
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
    return scale;
  }

  testWidgets('the phone setting is followed up to 1.6 and the app sizes are clearly different', (tester) async {
    expect(await shown(tester, 1.3, 'normal'), closeTo(1.3, 0.01));
    expect(await shown(tester, 2.0, 'normal'), closeTo(1.6, 0.01));
    expect(await shown(tester, 1.0, 'large'), closeTo(1.2, 0.01));
    expect(await shown(tester, 1.0, 'xlarge'), closeTo(1.4, 0.01));
    expect(await shown(tester, 1.5, 'xlarge'), closeTo(1.6, 0.01));
  });

  test('extra large is saved and comes back', () {
    fit.setTextSize('xlarge');
    final saved = fit.toJson();
    fit.resetAllData();
    expect(fit.textSize, 'normal');
    fit.applyBackup(saved);
    expect(fit.textSize, 'xlarge');
  });

  const routes = [
    'home', 'progress', 'exercises', 'settings', 'preferences', 'preferences/general', 'preferences/training', 'preferences/data',
    'history', 'routines', 'tools', 'about', 'timeline', 'moments', 'passes', 'recovery', 'nutrition', 'split', 'measures', 'wellness',
    'notes', 'places', 'awards', 'circuits', 'routes', 'run', 'form', 'health', 'profile', 'compare', 'ai-plan', 'plan', 'tips', 'train',
  ];

  for (final (size, scale) in const [(Size(360, 760), 1.6), (Size(393, 852), 1.4), (Size(320, 640), 1.6)]) {
    testWidgets('main pages fit at ${size.width} with text $scale', (tester) async {
      await tester.runAsync(() async {
        final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
        for (final f in manifest) {
          final loader = FontLoader(f['family'] as String);
          for (final a in f['fonts'] as List) {
            loader.addFont(rootBundle.load(a['asset'] as String));
          }
          await loader.load();
        }
      });
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(const GymManeApp());
      final found = <String>[];
      for (final route in routes) {
        fit.goHome();
        switch (route) {
          case 'home':
            break;
          case 'progress':
            fit.goProgress();
          case 'exercises':
            fit.goExercises();
          case 'settings':
            fit.goSettings();
          default:
            fit.pushRoute(route);
        }
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        final error = tester.takeException();
        if (error != null) found.add('$route: ${error.toString().split('\n').first}');
      }
      expect(found, isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
