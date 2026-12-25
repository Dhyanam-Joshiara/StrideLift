import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/services/fit_export.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/workout_import.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

const press = '3d7wHyd';
const bench = 'EIeI8Vf';

LoggedSession logged(int daysAgo, List<LoggedSet> sets, {String id = press}) {
  final ex = fit.exerciseById(id)!;
  return LoggedSession(DateTime.now().subtract(Duration(days: daysAgo)), 1800, [LoggedExercise(id, ex.name, ex.primary, sets)]);
}

LoggedSet two(int reps, double kg, int then, double kgThen) => LoggedSet(reps, kg, parts: [(reps: then, weight: kgThen)]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
  });

  group('a set with lighter parts', () {
    test('is one set, with the work of all its parts', () {
      final e = LoggedExercise('x', 'X', 'shoulders', [LoggedSet(12, 10), two(8, 10, 4, 8), two(6, 10, 2, 8)]);
      expect(e.workingSets.length, 3);
      expect(e.volume, 120 + 80 + 32 + 60 + 16);
      expect(e.topWeight, 10);
      expect(e.sets[1].allReps, 12);
    });

    test('its estimated best never adds reps of different weights', () {
      expect(two(8, 10, 4, 8).oneRm, LoggedSet(8, 10).oneRm);
      expect(two(1, 20, 12, 18).oneRm, LoggedSet(12, 18).oneRm);
      expect(LoggedSet(8, 10, kind: SetKind.warmup, parts: [(reps: 4, weight: 8.0)]).oneRm, 0);
      expect(LoggedSet(8, 10, kind: SetKind.warmup, parts: [(reps: 4, weight: 8.0)]).volume, 0);
    });

    test('saves, loads, and an old app still finds the main numbers', () {
      final json = two(8, 10, 4, 8).toJson();
      expect(json['r'], 8);
      expect(json['w'], 10);
      final back = LoggedSet.fromJson(json);
      expect(back.parts, [(reps: 4, weight: 8.0)]);
      expect(LoggedSet.fromJson({'r': 8, 'w': 10}).parts, isEmpty);
      expect(LoggedSet(8, 10).toJson().containsKey('pt'), isFalse);
      expect(LoggedSet.fromJson({'r': 8, 'w': 10, 'pt': 'broken'}).parts, isEmpty);
      expect(LoggedSet.fromJson({'r': 8, 'w': 10, 'pt': [1, {'r': 3}, {'r': 3, 'w': 5}]}).parts, [(reps: 3, weight: 5.0)]);
      final live = SessionSet(8, 10, true, parts: [(reps: 4, weight: 8)]);
      expect(SessionSet.fromJson(live.toJson()).logged.parts, live.parts);
    });

    test('reads like a sentence', () {
      expect(fit.setText(two(8, 10, 4, 8)), '10 kg × 8, then 8 kg × 4');
      expect(fit.loggedSetLabel(two(8, 10, 4, 8)), '10×8, then 8×4');
    });

    test('goes back and forth through CSV', () {
      fit.sessions.add(logged(2, [LoggedSet(12, 10), LoggedSet(8, 10, parts: [(reps: 4, weight: 8), (reps: 3, weight: 5.5)])]));
      final csv = fit.exportCsv();
      expect(csv.split('\n').first, endsWith(',lighter_parts'));
      expect(csv, contains('8x4 5.5x3'));
      final result = parseImport(csv);
      fit.sessions.clear();
      fit.sessions.add(logged(2, [LoggedSet(12, 10)]));
      expect(fit.exportCsv().split('\n').first, endsWith(',note'));
      expect(result.sessions.single.exercises.single.sets.last.parts, [(reps: 4, weight: 8.0), (reps: 3, weight: 5.5)]);
    });

    test('a watch file gets every part with its own weight', () {
      final plain = workoutFit(logged(1, [LoggedSet(8, 10)]));
      final parts = workoutFit(logged(1, [two(8, 10, 4, 8)]));
      expect(parts.length, greaterThan(plain.length));
    });
  });

  group('records and history', () {
    test('a lighter part can be a record, never the sum', () {
      fit.sessions.add(logged(9, [LoggedSet(8, 10), LoggedSet(10, 9)]));
      fit.sessions.add(logged(6, [two(8, 10, 4, 9)]));
      expect(fit.recordsIn(fit.sessions.last), 0);
      fit.sessions.add(logged(3, [two(3, 10, 14, 9)]));
      expect(fit.recordsIn(fit.sessions.last), 1);
      final s = fit.sessions.last.exercises.single;
      expect(fit.loggedSetLabel(fit.bestPiece(press, s.sets.single)), '9×14');
      expect(fit.repRecords(press).any((r) => r.reps == 14 && r.kg == 9), isTrue);
    });

    test('next time starts from the main part', () {
      fit.sessions.add(logged(2, [LoggedSet(12, 10), two(8, 10, 4, 8), two(6, 10, 2, 8)]));
      expect(fit.lastWordsFor(press), '10 kg × 12, 8, 6');
      fit.startWithExercise(press);
      final sets = fit.session!.exercises.single.sets;
      expect([for (final s in sets) (s.reps, s.weight, s.parts.length)], [(12, 10.0, 0), (8, 10.0, 0), (6, 10.0, 0)]);
    });

    test('text for a friend counts all reps and one set', () {
      final s = logged(1, [two(8, 10, 4, 8)]);
      final text = fit.workoutText(s);
      expect(text, contains('10 kg × 8, then 8 kg × 4'));
      expect(text, contains('12 reps'));
      expect(text, contains(t.setCount(1)));
    });
  });

  group('during a workout', () {
    test('one tap adds a lighter part, and it can be changed and taken away', () {
      fit.setWeightStep(1);
      fit.sessions.add(logged(2, [LoggedSet(8, 10)]));
      fit.startWithExercise(press);
      expect(fit.goLighter(0, 0), (reps: 4, weight: 8.0));
      fit.setPart(0, 0, 0, reps: 5);
      fit.bumpPartWeight(0, 0, 0, -1);
      expect(fit.session!.exercises.single.sets.single.parts, [(reps: 5, weight: 7.0)]);
      fit.goLighter(0, 0);
      final undo = fit.removePart(0, 0, 0)!;
      expect(fit.session!.exercises.single.sets.single.parts.length, 1);
      undo();
      expect(fit.session!.exercises.single.sets.single.parts.first, (reps: 5, weight: 7.0));
      fit.removePart(0, 0, 1);
      fit.toggleSet(0, 0);
      expect(fit.sessionVolumeKg, fit.isPaired(press) ? 2 * (80 + 35) : 80 + 35);
      expect(fit.sessionSetCount, (done: 1, total: 1));
      fit.finishSession();
      expect(fit.session!.summarySets, 1);
      expect(fit.sessions.last.exercises.single.sets.single.parts, [(reps: 5, weight: 7.0)]);
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.sessions.last.exercises.single.sets.single.parts, [(reps: 5, weight: 7.0)]);
    });

    test('uses a weight the person has used before', () {
      fit.sessions.add(logged(5, [LoggedSet(12, 8)]));
      fit.sessions.add(logged(2, [LoggedSet(8, 10)]));
      expect(fit.lighterPart(press, 8, 10).weight, 8);
    });

    test('keeps to the bar, the machine steps, pounds, and more help on assisted machines', () {
      expect(fit.lighterPart(bench, 8, 22.5), (reps: 4, weight: 20.0));
      expect(fit.lighterPart(bench, 8, 60).weight, 47.5);
      fit.setWeightStack(press, [5, 9, 14, 18]);
      expect(fit.lighterPart(press, 8, 18).weight, 14);
      fit.setWeightStack(press, []);
      fit.setExerciseUnits(press, 'lb');
      expect(fit.toShownFor(press, fit.lighterPart(press, 8, fit.fromShownFor(press, 25)).weight).round() % 5, 0);
      fit.setExerciseUnits(press, 'kg');
      fit.assistedOn.add(press);
      expect(fit.lighterPart(press, 8, 20).weight, greaterThan(20));
    });

    test('is not offered for time, distance or bodyweight sets', () {
      for (final id in ['plank-hold', 'running', 'wall-push-up']) {
        expect(fit.takesParts(id), isFalse, reason: id);
      }
      fit.startWithExercise(press);
      fit.setSessionWeight(0, 0, 0);
      expect(fit.goLighter(0, 0), isNull);
      fit.setSessionWeight(0, 0, 10);
      fit.addWarmupSets(0);
      expect(fit.goLighter(0, 0), isNull);
    });

    test('works for one side at a time', () {
      fit.sessions.add(logged(2, [LoggedSet(8, 10)]));
      fit.startWithExercise(press);
      fit.toggleSidedReps(press);
      fit.goLighter(0, 0);
      fit.setPart(0, 0, 0, reps: 4, kg: 8);
      expect(fit.session!.exercises.single.sets.single.logged.volume, 160 + 64);
    });
  });

  test('a finished workout can get, change and lose a lighter part', () {
    fit.sessions.add(logged(1, [LoggedSet(8, 10, rpe: 9, note: 'hi')]));
    final e = fit.sessions.last.exercises.single;
    fit.goLighterLogged(e, 0);
    fit.setLoggedPart(e, 0, 0, reps: 4, kg: 8);
    expect(e.sets.single.parts, [(reps: 4, weight: 8.0)]);
    fit.setLoggedReps(e, 0, 9);
    expect((e.sets.single.reps, e.sets.single.parts.length, e.sets.single.rpe, e.sets.single.note), (9, 1, 9.0, 'hi'));
    final undo = fit.removeLoggedPart(e, 0, 0)!;
    expect(e.sets.single.parts, isEmpty);
    undo();
    expect(e.sets.single.parts, [(reps: 4, weight: 8.0)]);
    fit.resumeLoggedSession(fit.sessions.last);
    expect(fit.session!.exercises.single.sets.single.parts, [(reps: 4, weight: 8.0)]);
  });

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('fits at ${size.width.round()}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.startCountdown = false;
      fit.sessions.add(logged(2, [LoggedSet(8, 12.5), LoggedSet(8, 12.5)]));
      await tester.pumpWidget(const GymManeApp());
      for (final layout in ['cards', 'list']) {
        fit.setSessionLayout(layout);
        fit.startWithExercise(press);
        await tester.pump(const Duration(seconds: 1));
        expect(find.text(t.wentLighterInSet(1)), findsNothing, reason: 'nothing lifted yet');
        fit.toggleSet(0, 0);
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(find.text(t.wentLighterInSet(1)), findsNothing, reason: 'the rest bar asks');
        await tester.ensureVisible(find.text(t.lighterAsk(1)));
        await tester.tap(find.text(t.lighterAsk(1)));
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(t.partThen), findsOneWidget, reason: 'the set is open to change the numbers');
        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.bySemanticsLabel(t.removePart));
        await tester.pump();
        await tester.tap(find.bySemanticsLabel(t.removePart));
        await tester.pump(const Duration(milliseconds: 400));
        expect(fit.session!.exercises.single.sets.first.parts, isEmpty);
        fit.skipRest();
        await tester.pump(const Duration(seconds: 5));
        expect(find.text(t.wentLighterInSet(1)), findsOneWidget);
        fit.discardSession();
        await tester.pump(const Duration(seconds: 1));
      }
      final s = fit.sessions.last;
      showEditLoggedSheet(tester.element(find.byType(Scaffold).first), s, s.exercises.single);
      await tester.pump(const Duration(seconds: 1));
      await tester.ensureVisible(find.text(t.wentLighter).first);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.text(t.wentLighter).first);
      await tester.pump(const Duration(milliseconds: 400));
      expect(s.exercises.single.sets.first.parts.length, 1);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }

  test('going lighter from a very light weight never offers nothing', () {
    fit.resetAllData();
    final id = fit.allExercises.firstWhere((e) => e.equipment == 'Dumbbell' && fit.takesParts(e.id)).id;
    for (final kg in [1.0, 2.0, 2.5, 5.0]) {
      final part = fit.lighterPart(id, 10, kg);
      expect(part.weight, inExclusiveRange(0, kg), reason: '$kg kg');
    }
  });
}
