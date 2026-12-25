import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/next_set_advice.dart';
import 'package:gymmane/models/progress_line.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/exercise_history_sheet.dart';
import 'package:gymmane/widgets/progress_head.dart';
import 'package:gymmane/widgets/ready_card.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

const benchId = 'EIeI8Vf';

String idOf(String name) => fit.matchExerciseByName(name)!.id;

LoggedSession add(String id, int ago, List<LoggedSet> sets, {String muscle = 'chest', int hour = 12}) {
  final s = LoggedSession(atClock(shiftDays(todayDate(), -ago), hour, 0), 2400, [LoggedExercise(id, id, muscle, sets)]);
  fit.sessions
    ..add(s)
    ..sort((a, b) => a.date.compareTo(b.date));
  fit.persistNow();
  return s;
}

LoggedSession move(String id, int ago, double km, int min) => add(id, ago, [LoggedSet(0, 0, sec: min * 60, km: km)], muscle: 'quads');

Future<void> settle(WidgetTester tester, [int n = 4]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 350));
  }
}

Future<void> openApp(WidgetTester tester, {double w = 393, double h = 852, double scale = 1}) async {
  tester.view.physicalSize = Size(w, h);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  await tester.pumpWidget(const GymManeApp());
  await tester.pump(const Duration(seconds: 1));
}

Future<void> closeApp(WidgetTester tester) async {
  fit.resetAllData();
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 20));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit
      ..resetAllData()
      ..onboarded = true
      ..setUnits('kg');
    setAppLanguage('en');
  });
  tearDown(() => fit.resetAllData());

  WorkoutSession startThree() {
    final r = fit.createRoutine('Three');
    final ids = [benchId, idOf('Barbell Squat'), idOf('Dumbbell Hammer Curl')];
    for (final id in ids) {
      fit.toggleRoutineExercise(r, id);
    }
    fit
      ..startCountdown = false
      ..startRoutine(fit.routineById(r)!);
    return fit.session!;
  }

  group('removing an exercise from the workout', () {
    test('Undo brings back the ticked sets, the place and the superset', () {
      final s = startThree();
      final ids = [for (final e in s.exercises) e.id];
      fit
        ..toggleSessionLink(1)
        ..toggleSet(2, 0);
      expect(s.exercises[1].linkedNext, isTrue);
      final undo = fit.removeSessionExercise(2)!;
      expect(s.exercises.length, 2);
      expect(s.exercises.last.linkedNext, isFalse);
      undo();
      expect([for (final e in s.exercises) e.id], ids);
      expect(s.exercises[2].sets.first.done, isTrue);
      expect(s.exercises[1].linkedNext, isTrue);
    });

    test('Undo in the middle, and too late', () {
      final s = startThree();
      final ids = [for (final e in s.exercises) e.id];
      final undo = fit.removeSessionExercise(0)!;
      undo();
      expect([for (final e in s.exercises) e.id], ids);
      final late = fit.removeSessionExercise(0)!;
      fit.discardSession();
      late();
      expect(fit.session, isNull);
    });

    testWidgets('the question names the sets that go, and Undo is offered', (tester) async {
      startThree();
      fit.toggleSet(0, 0);
      await openApp(tester);
      await settle(tester);
      final drop = find.text(t.dropExerciseAction);
      await tester.ensureVisible(drop.first);
      await tester.tap(drop.first);
      await settle(tester);
      expect(find.textContaining('the set you ticked goes with it'), findsOneWidget);
      await tester.tap(find.text(t.drop));
      await settle(tester, 2);
      expect(fit.session!.exercises.length, 2);
      await tester.tap(find.text(t.undo));
      await settle(tester, 2);
      expect(fit.session!.exercises.length, 3);
      expect(fit.session!.exercises.first.sets.first.done, isTrue);
      await closeApp(tester);
    });
  });

  group('what counts as lifting', () {
    test('a ride, a rower, a swim and a stretch are no lifting day', () {
      for (final id in ['outdoor-cycling', 'cycling', 'rowing', 'elliptical', 'swim', 'outdoor-run']) {
        fit.sessions.clear();
        move(id, 0, 5, 30);
        final did = fit.workOf(fit.sessionsOn(todayDate()));
        expect((did.muscles.length, did.sports.join()), (0, id), reason: id);
      }
      fit.sessions.clear();
      add('childs-pose', 0, [LoggedSet(0, 0, sec: 60)], muscle: 'back');
      final did = fit.workOf(fit.sessionsOn(todayDate()));
      expect((did.muscles.length, did.sports.length), (0, 0));
    });

    test('bench press and a burpee finisher stay lifting', () {
      add(benchId, 0, [LoggedSet(8, 60)]);
      add('burpee', 0, [LoggedSet(12, 0)], muscle: 'quads');
      final did = fit.workOf(fit.sessionsOn(todayDate()));
      expect((did.muscles.length, did.sports.length), (2, 0));
    });

    test('a ride is still a hard day', () {
      for (var i = 0; i < 4; i++) {
        move('outdoor-cycling', i, 25, 60);
      }
      expect(fit.hardDaysInARow, 4);
    });
  });

  group('medals for distance', () {
    test('Half marathon and Marathon count only kilometres on foot', () {
      move('swim', 4, 2, 60);
      move('outdoor-cycling', 3, 60, 150);
      expect([for (final a in [AwardId.km5, AwardId.km21, AwardId.km42]) fit.awardValue(a)], [0, 0, 0]);
      expect(fit.awardValue(AwardId.km100), 62);
      move('outdoor-run', 2, 6.5, 40);
      move('outdoor-walk', 1, 3, 40);
      expect(fit.awardValue(AwardId.km21), 9);
      expect(fit.awardValue(AwardId.km100), 71);
    });

    test('a medal that was given stays', () {
      move('outdoor-cycling', 3, 60, 150);
      fit.awards[AwardId.km42.name] = DateTime(2026, 9, 1);
      fit.refreshAwards(silent: true);
      expect(fit.hasAward(AwardId.km42), isTrue);
      expect(fit.hasAward(AwardId.km21), isFalse);
      expect(fit.awardWonAt(AwardId.km42), DateTime(2026, 9, 1));
    });
  });

  group('the numbers on Progress fit together', () {
    test('thirty days are the same thirty days for the sentence and the card', () {
      for (final (ago, hour) in [(0, 0), (12, 10), (29, 1), (30, 23), (45, 9), (59, 9), (60, 9)]) {
        add(benchId, ago, [LoggedSet(10, 100)], hour: hour);
      }
      final lifted = fit.progressSeries.singleWhere((s) => s.what == LineWhat.lifted);
      expect((lifted.values.last, fit.volume30dKg, fit.volumeBefore30dKg), (3000.0, 3000.0, 3000.0));
      expect(lifted.values[lifted.values.length - 2], 3000.0);
      expect(lineNewsText(LineNews(LineWord.sum, series: lifted, gain: 3000)), contains('in the last 30 days'));
    });

    test('an estimated best lift is written the same way everywhere', () {
      for (final unit in ['kg', 'lb']) {
        fit.sessions.clear();
        fit.setUnits(unit);
        add(benchId, 40, [LoggedSet(5, 45.7)]);
        add(benchId, 2, [LoggedSet(4, 50)]);
        final s = fit.progressSeries.singleWhere((s) => s.what == LineWhat.lift);
        final (then, now) = (s.values.nonNulls.first, s.values.nonNulls.last);
        expect(lineValue(s, now).replaceAll('\u00a0', ' '), fit.weightLabel(fit.bestLift(benchId)), reason: unit);
        expect(fit.recordDetail(fit.exerciseRecord(benchId)!), t.oneRmEst(fit.weightLabel(now)));
        final gain = fit.toDisplayWeight(now) - fit.toDisplayWeight(then);
        final words = lineNewsText(LineNews(LineWord.better, series: s, gain: now - then));
        expect(words, contains('${gain.toStringAsFixed(1)}\u00a0$unit stronger'), reason: unit);
        if (unit == 'kg') expect((then, now), (53.3, 56.7));
      }
    });
  });

  testWidgets('the history sheet shows the best single lift, not the last one', (tester) async {
    add(benchId, 9, [LoggedSet(10, 60)]);
    add(benchId, 5, [LoggedSet(9, 60)]);
    add(benchId, 1, [LoggedSet(6, 60)]);
    await openApp(tester);
    showExerciseHistorySheet(tester.element(find.byType(Scaffold).first), benchId);
    await settle(tester);
    expect(find.textContaining('80 kg', findRichText: true), findsWidgets);
    expect(find.textContaining('72 kg', findRichText: true), findsNothing);
    await closeApp(tester);
  });

  test('yesterday is called yesterday', () {
    add(benchId, 3, [LoggedSet(8, 60)]);
    fit.saveMood(2, date: atClock(shiftDays(todayDate(), -1), 20, 0));
    String said() => hintFactText(benchId, const NextSetAdvice(AdviceKind.same, [], base: 0), fit.readinessFor('chest').tiring.first.fact);
    expect(said(), 'Yesterday you felt low.');
    expect([for (final r in fit.ready!.reasons) readyReasonText(r)], contains('You felt low yesterday'));
    fit.saveMood(2);
    expect(said(), 'You said you feel low.');
    fit
      ..moods.clear()
      ..sessions.clear();
    add(benchId, 1, [LoggedSet(8, 60)]).energy = 2;
    expect(said(), 'Yesterday you said your energy was low.');
    add(benchId, 0, [LoggedSet(8, 60)]).energy = 2;
    expect(said(), 'You said your energy is low.');
  });
}
