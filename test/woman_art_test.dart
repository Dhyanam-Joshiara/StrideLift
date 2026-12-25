import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/plan_pdf.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/exercise_art.dart';
import 'package:gymmane/widgets/exercise_media.dart';
import 'package:shared_preferences/shared_preferences.dart';

String _id(String name) => fit.matchExerciseByName(name)!.id;

Set<String> _shown(WidgetTester tester) =>
    tester.widgetList<ExerciseArt>(find.byType(ExerciseArt)).map((a) => a.slug).toSet();

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setLanguage('en');
  });

  test('the list of drawings with a woman matches the files, each beside its original', () {
    final files = Directory('assets/art')
        .listSync()
        .map((f) => f.uri.pathSegments.last)
        .where((n) => n.endsWith('.f.txt'))
        .map((n) => n.substring(0, n.length - 6))
        .toSet();
    expect(files, kWomanArt);
    for (final slug in kWomanArt) {
      expect(File('assets/art/$slug.txt').existsSync(), isTrue, reason: slug);
    }
  });

  test('every drawing loads with the same number of frames as the original', () async {
    for (final slug in kWomanArt) {
      final man = await loadExerciseArt(slug);
      final woman = await loadExerciseArt(artFor(slug, 'female'));
      expect(woman.frames.length, man.frames.length, reason: slug);
      expect(woman.bounds, isNot(man.bounds), reason: slug);
      expect(const Rect.fromLTRB(0, 0, 512, 512).expandToInclude(woman.bounds), const Rect.fromLTRB(0, 0, 512, 512),
          reason: slug);
      for (final f in woman.frames) {
        expect(f.getBounds().height, greaterThan(200), reason: slug);
      }
    }
  });

  test('without a drawing of a woman, and for everyone else, the original is used', () {
    expect(artFor('squat', 'female'), 'squat.f');
    expect(artFor('squat', 'male'), 'squat');
    expect(artFor('ab-wheel', 'female'), 'ab-wheel');
    expect(artFor('', 'female'), '');
  });

  test('all drawings in the app go through the choice', () {
    final loose = <String>[];
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
      if (f.path.endsWith('exercise_art.dart')) continue;
      final code = f.readAsStringSync();
      if (code.contains('assets/art/')) loose.add(f.path);
      for (final m in RegExp(r'\b(?:ExerciseArt|loadExerciseArt)\([^;]{0,60}').allMatches(code)) {
        if (!m.group(0)!.contains('artFor(')) loose.add('${f.path}: ${m.group(0)}');
      }
    }
    expect(loose, isEmpty);
  });

  testWidgets('the drawing follows the body picture and changes at once', (tester) async {
    final ex = fit.exerciseById(_id('Barbell Full Squat'))!;
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: ListenableBuilder(listenable: fit, builder: (_, _) => ExerciseMedia(ex: ex, live: true, loops: 1)),
    ));
    await _settle(tester);
    expect(_shown(tester), {'squat'});
    fit.updateProfile(sex: 'female');
    await _settle(tester);
    expect(_shown(tester), {'squat.f'});
    fit.setBodyFigure('male');
    await _settle(tester);
    expect(_shown(tester), {'squat'});
    fit.setBodyFigure('female');
    await _settle(tester);
    expect(_shown(tester), {'squat.f'});
    expect(tester.takeException(), isNull);
  });

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('list, detail and workout show her at ${size.width.round()}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      fit.setBodyFigure('female');
      final squat = _id('Barbell Full Squat');
      fit.route = 'exercises';
      await tester.pumpWidget(const GymManeApp());
      fit.setExSearch('full squat');
      await _settle(tester);
      expect(_shown(tester), contains('squat.f'));
      expect(_shown(tester), isNot(contains('squat')));
      fit.openExercise(squat);
      await _settle(tester);
      await tester.tap(find.text(t.howToDoIt));
      await _settle(tester);
      expect(_shown(tester), contains('squat.f'));
      await tester.binding.handlePopRoute();
      await _settle(tester);
      final id = fit.createRoutine('Hers');
      for (final name in ['Barbell Full Squat', 'Dumbbell Lateral Raise', 'Barbell Incline Bench Press']) {
        fit.toggleRoutineExercise(id, _id(name));
      }
      fit.startRoutine(fit.routines.single);
      await _settle(tester);
      if (size.width >= 360) expect(_shown(tester), contains('squat.f'), reason: 'the smallest phone with large text has no drawing');
      expect(_shown(tester).intersection(kWomanArt), isEmpty);
      expect(tester.takeException(), isNull);
      fit.saveAndExit();
      await _settle(tester);
    });
  }

  testWidgets('the shared plan prints her', (tester) async {
    final id = fit.createRoutine('Hers');
    fit.toggleRoutineExercise(id, _id('Barbell Full Squat'));
    final now = DateTime(2026, 3, 4);
    Future<String> plan() async => latin1.decode((await tester.runAsync(() => buildPlanPdf(fit.routines, now: now)))!);
    final his = await plan();
    expect(await plan(), his);
    fit.setBodyFigure('female');
    expect(await plan(), isNot(his));
    await tester.pump(const Duration(seconds: 1));
  });
}
