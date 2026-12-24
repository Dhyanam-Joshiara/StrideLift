import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/nutrition_art.dart';
import 'package:gymmane/widgets/part_hints.dart';
import 'package:gymmane/widgets/split_names.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    setAppLanguage('en');
  });

  testWidgets('the muscle map parts count the same days as the card', (tester) async {
    final monday = fit.weekStartOf(todayDate());
    fit.sessions.add(LoggedSession(shiftDays(monday, -1).add(const Duration(hours: 12)), 1800, [
      LoggedExercise('shoulder-press', 'Overhead Press', 'shoulders', [LoggedSet(8, 20), LoggedSet(8, 20)]),
    ]));
    final id = fit.matchExerciseByName('Lateral Raise')!.id;
    fit.sessions.add(LoggedSession(shiftDays(monday, -2).add(const Duration(hours: 12)), 1800, [
      LoggedExercise(id, 'Lateral Raise', 'shoulders', [LoggedSet(12, 8), LoggedSet(12, 8)]),
    ]));
    double total(bool week) => fit.partsOfMuscle('shoulders', week: week).fold(0.0, (a, r) => a + r.sets);
    expect(total(true), 0);
    expect(total(false), greaterThan(0));
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SingleChildScrollView(child: PartWeekRows('shoulders', week: true)))));
    expect(find.text(t.partThisWeek.toUpperCase()), findsOneWidget);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SingleChildScrollView(child: PartWeekRows('shoulders', week: false)))));
    expect(find.text(t.partLast30.toUpperCase()), findsOneWidget);
    expect(MusclePart.shoulderSide.muscle, 'shoulders');
  });

  test('a date at the edge of the weight line stays inside it', () {
    expect(keptInside(300, 40, 320), 280);
    expect(keptInside(-12, 40, 320), 0);
    expect(keptInside(100, 40, 320), 100);
  });

  testWidgets('a long title on Home is not cut on a small phone with large text', (tester) async {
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
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    fit.onboarded = true;
    fit.useSplit('ppl6');
    for (var d = 1; d <= 7; d++) {
      fit.setSplitDay(d, const SplitDay(muscles: ['lats', 'back', 'biceps', 'forearms']));
    }
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    final title = musclesTitle(fit.todaySplit!.muscles);
    final text = tester.renderObject<RenderParagraph>(find.text(title).first);
    expect(text.didExceedMaxLines, isFalse);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  });
}
