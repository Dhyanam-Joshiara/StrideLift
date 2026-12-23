import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';
const squat = 'qXTaZnJ';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.startCountdown = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
  });

  void workouts(int n, String id) {
    final ex = fit.exerciseById(id)!;
    for (var i = 1; i <= n; i++) {
      fit.sessions.insert(
          0,
          LoggedSession(DateTime.now().subtract(Duration(days: 4 * i)), 1800,
              [LoggedExercise(id, ex.name, ex.primary, [LoggedSet(8, 20)])]));
    }
  }

  Iterable<String> kinds() => fit.sessionPicks.map((id) => fit.exerciseById(id)!.equipment);

  for (final muscles in const [
    ['chest', 'shoulders', 'triceps'],
    ['back', 'biceps'],
    ['quads', 'hamstrings', 'glutes', 'calves'],
  ]) {
    test('a beginner is not offered a barbell for ${muscles.first}, today or for a past day', () {
      fit.trained = 'never';
      fit.startMuscles(muscles, on: shiftDays(todayDate(), -1));
      expect(fit.sessionPicks, isNotEmpty);
      expect(kinds(), isNot(contains('Barbell')));
      fit.shufflePicks();
      expect(kinds(), isNot(contains('Barbell')));
      fit.closeTrain();
      fit.trained = null;
      fit.startMuscles(muscles);
      expect(kinds(), isNot(contains('Barbell')));
    });
  }

  test('people with history or who train regularly see no change', () {
    fit.trained = 'regular';
    fit.startMuscles(const ['chest']);
    expect(fit.sessionPicks, contains(bench));
    fit.closeTrain();
    fit.trained = 'never';
    workouts(3, 'wide-grip-lat-pulldown');
    fit.startMuscles(const ['chest']);
    expect(fit.sessionPicks, contains(bench));
  });

  test('a barbell lift they did or marked stays offered', () {
    fit.trained = 'never';
    fit.favorites[bench] = true;
    fit.startMuscles(const ['chest'], on: shiftDays(todayDate(), -1));
    expect(fit.sessionPicks, contains(bench));
  });

  test('the weight of the bar is said once', () {
    fit.startWithExercise(bench);
    expect(fit.barWeightNote(bench), '20 kg');
    fit.addExerciseToSession(squat);
    expect(fit.barWeightNote(squat), isNull);
    fit.persistNow();
    fit.loadFromStore();
    expect(fit.barWeightNote(bench), '20 kg');
    fit.discardSession();
    fit.startWithExercise(squat);
    expect(fit.barWeightNote(squat), isNull);
    fit.discardSession();
    fit.resetAllData();
    expect(fit.barTold, isFalse);
    fit.setUnits('lb');
    fit.startWithExercise(bench);
    expect(fit.barWeightNote(bench), '45 lb');
    fit.discardSession();
  });

  test('nobody with history is told', () {
    workouts(3, 'wide-grip-lat-pulldown');
    fit.startWithExercise(bench);
    expect(fit.barWeightNote(bench), isNull);
  });

  for (final manual in [false, true]) {
    testWidgets('the note fits on a small phone${manual ? ' for a past workout' : ''}', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(const GymManeApp());
      if (manual) {
        fit.startPicking(on: shiftDays(todayDate(), -1));
        fit.togglePick(bench);
        fit.startSession();
      } else {
        fit.startWithExercise(bench);
      }
      await tester.pump(const Duration(seconds: 1));
      expect(find.textContaining(t.barAlready('20 kg')), findsOneWidget);
      fit.setSessionLayout('list');
      await tester.pump(const Duration(seconds: 1));
      expect(find.textContaining(t.barAlready('20 kg')), findsOneWidget);
      expect(tester.takeException(), isNull);
      fit.discardSession();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
