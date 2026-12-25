import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/run_screen.dart';
import 'package:gymmane/services/fit_export.dart';
import 'package:gymmane/services/gpx_file.dart';
import 'package:gymmane/widgets/route_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/auto_pause.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_notice.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SimSource implements RunSource {
  final fixes = StreamController<RunFix>.broadcast(sync: true);

  @override
  Future<RunPermission> ensurePermission() async => RunPermission.granted;

  @override
  Stream<RunFix> watch({required String title, required String text}) => fixes.stream;
}

class MemoryJournal implements RunJournal {
  final lines = <String>[];

  @override
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan}) async {}
  @override
  Future<void> step(int index, double fromSec, double fromMeters) async {}
  @override
  Future<void> sample(RouteSample s) async {}
  @override
  Future<void> mark({required bool paused, required DateTime at}) async {}
  @override
  Future<void> auto({required DateTime at, DateTime? stoppedAt}) async => lines.add(stoppedAt == null ? 'g' : 'q');
  @override
  Future<SavedRun?> read() async => null;
  @override
  Future<void> clear() async {}
}

const metre = 1 / 111195.0;

class Sim {
  Sim({this.speedGiven = true, int seed = 7, DateTime? start, RunJournal? journal, bool on = true})
      : now = start ?? DateTime(2026, 5, 4, 7),
        random = math.Random(seed) {
    run = RunTracker(
        source: source,
        journal: journal ?? MemoryJournal(),
        now: () => now,
        autoPauses: on ? null : (_) => false,
        notice: (kind, _) => notices.add(kind));
    run.onAuto = (paused) => said.add(paused);
  }

  final bool speedGiven;
  final math.Random random;
  final source = SimSource();
  late final RunTracker run;
  DateTime now;
  double at = 0;
  double truthMeters = 0;
  double _driftNorth = 0;
  double _driftEast = 0;
  int truthMoving = 0;
  final said = <bool>[];
  final notices = <RunNoticeKind>[];

  int get pauses => said.where((p) => p).length;

  Future<void> start([RunActivity a = RunActivity.run, IntervalPlan? plan]) =>
      run.start(a, title: 'Run', text: 'x', plan: plan);

  double _bell() => math.sqrt(-2 * math.log(1 - random.nextDouble())) * math.cos(2 * math.pi * random.nextDouble());

  void fix({double jitter = 0, double speed = 0, double accuracy = 8, double? altitude = 100, double drift = 0}) {
    final r = jitter * math.sqrt(random.nextDouble()), a = random.nextDouble() * 2 * math.pi;
    _driftNorth = _driftNorth * 0.97 + _bell() * drift * 0.24;
    _driftEast = _driftEast * 0.97 + _bell() * drift * 0.24;
    source.fixes.add(RunFix(
        10 + (at + r * math.cos(a) + _driftNorth) * metre, 20 + (r * math.sin(a) + _driftEast) * metre, now,
        accuracy: accuracy, altitude: altitude, speed: speedGiven ? (speed + _bell() * 0.15).abs() : null));
  }

  void move(double speed, int seconds, {double noise = 2.0, double accuracy = 8}) {
    for (var i = 0; i < seconds; i++) {
      now = now.add(const Duration(seconds: 1));
      at += speed;
      truthMeters += speed;
      truthMoving++;
      fix(drift: noise, speed: speed, accuracy: accuracy);
      run.tick();
    }
  }

  void stand(int seconds, {double jitter = 3, double accuracy = 8}) {
    for (var i = 0; i < seconds; i++) {
      now = now.add(const Duration(seconds: 1));
      fix(jitter: jitter, accuracy: accuracy);
      run.tick();
    }
  }

  void silence(int seconds) {
    for (var i = 0; i < seconds; i++) {
      now = now.add(const Duration(seconds: 1));
      run.tick();
    }
  }
}

final table = <String>[];

void report(String name, Sim s) {
  final dm = s.run.meters - s.truthMeters, dt = s.run.activeSec - s.truthMoving;
  table.add('${name.padRight(44)} ${s.truthMeters.round()} m ${dm >= 0 ? '+' : ''}${dm.round()} m   '
      '${s.truthMoving} s ${dt >= 0 ? '+' : ''}$dt s   pauses ${s.pauses}');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
  });

  tearDownAll(() {
    debugPrint(table.join('\n'));
  });

  Future<Sim> sim({bool speed = true, RunActivity a = RunActivity.run, int seed = 7, DateTime? start}) async {
    final s = Sim(speedGiven: speed, seed: seed, start: start);
    await s.start(a);
    addTearDown(() => s.run.discard());
    return s;
  }

  for (final speed in [true, false]) {
    final how = speed ? 'speed' : 'no speed';

    test('a traffic light of 40 seconds, $how', () async {
      final s = await sim(speed: speed);
      s.move(3, 300);
      s.stand(40);
      expect(s.run.autoPaused, isTrue);
      s.move(3, 300);
      expect(s.run.autoPaused, isFalse);
      report('traffic light 40 s, run, $how', s);
      expect(s.pauses, 1);
      expect(s.run.meters, closeTo(s.truthMeters, 25));
      expect(s.run.activeSec, closeTo(s.truthMoving, 5));
      expect(s.run.result()!.build!.meters, closeTo(s.run.meters, 2));
    });

    test('several lights, $how', () async {
      final s = await sim(speed: speed);
      for (final wait in [25, 60, 45, 90, 30]) {
        s.move(3, 200);
        s.stand(wait);
      }
      s.move(3, 200);
      report('five lights, run, $how', s);
      expect(s.pauses, speed ? 5 : greaterThanOrEqualTo(4));
      expect(s.run.meters, closeTo(s.truthMeters, 80));
      expect(s.run.activeSec, closeTo(s.truthMoving, speed ? 12 : 40));
      expect(s.run.kmSplits.length, 3);
      for (final split in s.run.kmSplits) {
        expect(split, closeTo(333, 12));
      }
    });

    for (final jitter in [5.0, 10.0, 20.0]) {
      test('standing with $jitter m jitter, $how', () async {
        final s = await sim(speed: speed);
        s.move(3, 200);
        s.stand(600, jitter: jitter, accuracy: 15);
        expect(s.run.autoPaused, isTrue);
        report('10 min standing, jitter ${jitter.round()} m, $how', s);
        expect(s.pauses, 1);
        expect(s.run.meters, closeTo(600, 30));
        expect(s.run.activeSec, closeTo(200, 8));
        s.move(3, 100);
        expect(s.run.autoPaused, isFalse);
        expect(s.run.meters, closeTo(900, 40));
        expect(s.run.activeSec, closeTo(300, jitter > 10 ? 20 : 8));
      });
    }

    test('a slow walk at 2 km/h is not paused, $how', () async {
      for (final seed in [1, 2, 3, 4, 5]) {
        final s = await sim(speed: speed, a: RunActivity.walk, seed: seed);
        fit.setAutoPause('walk', true);
        s.move(2 / 3.6, 900, noise: 3);
        if (seed == 1) report('15 min walk at 2 km/h, $how', s);
        expect(s.pauses, 0, reason: 'seed $seed');
        expect(s.run.activeSec, 900);
      }
    });

    test('a steep hike at 1.5 km/h is not paused, a rest is, $how', () async {
      fit.setAutoPause('hike', true);
      final s = await sim(speed: speed, a: RunActivity.hike);
      s.move(1.5 / 3.6, 900, noise: 2);
      expect(s.pauses, 0);
      s.stand(180, jitter: 4);
      s.move(1.5 / 3.6, 300, noise: 2);
      report('steep hike 1.5 km/h with a 3 min rest, $how', s);
      expect(s.pauses, 1);
      expect(s.run.activeSec, closeTo(1200, 45));
      expect(s.run.meters, closeTo(s.truthMeters, speed ? 40 : 100));
    });

    test('a ride with short stops, $how', () async {
      final s = await sim(speed: speed, a: RunActivity.ride);
      for (var i = 0; i < 4; i++) {
        s.move(6, 120);
        s.stand(7);
        s.move(6, 120);
        s.stand(30);
      }
      s.move(6, 120);
      report('ride, 4 stops of 7 s and 4 of 30 s, $how', s);
      expect(s.pauses, 4);
      expect(s.run.meters, closeTo(s.truthMeters, 80));
      expect(s.run.activeSec, closeTo(s.truthMoving + 28, speed ? 12 : 30));
      expect(s.run.meters, closeTo(s.truthMeters, 80));
    });
  }

  test('a tunnel is not standing still', () async {
    final s = await sim();
    s.move(3, 200);
    s.silence(60);
    s.at += 180;
    s.truthMeters += 180;
    s.truthMoving += 60;
    expect(s.run.signalLost, isTrue);
    s.move(3, 200);
    report('tunnel of 60 s without signal', s);
    expect(s.pauses, 0);
    expect(s.run.activeSec, 460);
    expect(s.run.meters, closeTo(s.truthMeters, 15));
  });

  test('signal lost while paused and found further on', () async {
    final s = await sim();
    s.move(3, 200);
    s.stand(60);
    s.silence(60);
    s.at += 150;
    s.truthMeters += 150;
    s.truthMoving += 50;
    s.move(3, 200);
    report('signal lost during a stop, found 150 m on', s);
    expect(s.pauses, 1);
    expect(s.run.meters, closeTo(s.truthMeters, 15));
    expect(s.run.activeSec, closeTo(s.truthMoving, 8));
  });

  test('bad accuracy changes nothing', () async {
    final s = await sim();
    s.stand(60, accuracy: 80);
    expect(s.pauses, 0);
    s.truthMoving += 60;
    s.move(3, 100);
    s.stand(30, accuracy: 60);
    s.truthMoving += 30;
    s.move(3, 100);
    report('bad accuracy at the start and in the middle', s);
    expect(s.pauses, 0);
    expect(s.run.activeSec, 290);
  });

  test('a stop at the very beginning', () async {
    final s = await sim();
    s.stand(60, jitter: 8);
    expect(s.run.autoPaused, isTrue);
    expect(s.run.meters, lessThan(1));
    s.move(3, 200);
    report('standing 60 s right after start', s);
    expect(s.run.activeSec, closeTo(200, 4));
    expect(s.run.meters, closeTo(600, 15));
  });

  test('a stop at the very end, finished while paused', () async {
    final s = await sim();
    s.move(3, 300);
    s.stand(120);
    s.run.pause();
    report('standing 120 s, then finish', s);
    final r = s.run.result()!;
    expect(r.activeSec, closeTo(300, 4));
    expect(r.end.difference(r.start).inSeconds, 420);
    expect(r.build!.meters, closeTo(900, 15));
    final session = fit.saveRun(r);
    expect(session.durationSec, 420);
    expect(session.exercises.single.sets.single.sec, r.activeSec);
  });

  test('finishing inside the first seconds of a stop keeps them', () async {
    final s = await sim();
    s.move(3, 300);
    s.stand(6);
    expect(s.pauses, 0);
    expect(s.run.activeSec, 306);
  });

  test('the pause button wins over the automatic pause', () async {
    final s = await sim();
    s.move(3, 100);
    s.stand(40);
    final paused = s.run.activeSec;
    s.run.pause();
    expect(s.run.autoPaused, isFalse);
    s.move(3, 100);
    expect(s.run.phase, RunPhase.paused);
    expect(s.run.activeSec, paused);
    expect(s.run.meters, closeTo(300, 15));
    await s.run.resume(title: 'Run', text: 'x');
    s.move(3, 100);
    expect(s.run.activeSec, paused + 100);
    expect(s.run.meters, closeTo(600, 20));
  });

  test('go on during an automatic pause goes on and stays on until they have moved', () async {
    final s = await sim();
    s.move(3, 100);
    s.stand(40);
    final before = s.run.activeSec;
    s.run.goNow();
    expect(s.run.autoPaused, isFalse);
    s.stand(120);
    expect(s.pauses, 1);
    expect(s.run.activeSec, before + 120);
    s.move(3, 30);
    s.stand(40);
    expect(s.pauses, 2);
    expect(s.run.activeSec, closeTo(before + 150, 4));
  });

  test('resume also ends an automatic pause', () async {
    final s = await sim();
    s.move(3, 100);
    s.stand(40);
    await s.run.resume(title: 'Run', text: 'x');
    expect((s.run.phase, s.run.autoPaused), (RunPhase.running, false));
  });

  test('walks and hikes are off unless switched on, and the switch works mid run', () async {
    for (final a in [RunActivity.walk, RunActivity.hike]) {
      final s = await sim(a: a);
      s.move(1.2, 100);
      s.stand(120);
      expect(s.pauses, 0);
    }
    final s = await sim();
    s.move(3, 100);
    s.stand(40);
    fit.setAutoPause('run', false);
    s.run.tick();
    expect(s.run.autoPaused, isFalse);
    s.stand(60);
    expect(s.pauses, 1);
  });

  test('timed interval steps are never paused, distance steps are', () async {
    final s = Sim();
    const plan = IntervalPlan(id: 'speed', warmSec: 60, reps: 2, workSec: 0, workMeters: 400, restSec: 90, coolSec: 60);
    await s.start(RunActivity.run, plan);
    addTearDown(() => s.run.discard());
    s.stand(40);
    expect(s.pauses, 0);
    s.move(3, 20);
    expect(s.run.guide!.step!.meters, 400);
    s.move(3, 40);
    s.stand(40);
    expect(s.run.autoPaused, isTrue);
    s.move(3, 100);
    expect(s.run.guide!.step!.kind, RunStepKind.rest);
    s.stand(80);
    expect(s.run.autoPaused, isFalse);
    expect(s.pauses, 1);
  });

  for (final kind in [RunKind.easy, RunKind.long, RunKind.recovery]) {
    test('a planned ${kind.name} run pauses by itself and its minutes are moving time', () async {
      final s = Sim();
      await s.start(RunActivity.run, RunPlan.flat(kind, 5).guide);
      addTearDown(() => s.run.discard());
      s.move(2.7, 120);
      s.stand(200);
      expect(s.run.autoPaused, isTrue);
      expect(s.run.guide!.finished, isFalse);
      s.move(2.7, 170);
      expect(s.pauses, 1);
      expect(s.run.guide!.finished, isFalse);
      expect((s.run.activeSec - s.truthMoving).abs(), lessThan(6));
      s.move(2.7, 20);
      expect(s.run.guide!.finished, isTrue);
      s.stand(40);
      expect(s.run.autoPaused, isTrue);
    });
  }

  test('running and walking in turn keeps the clock running', () async {
    final s = Sim();
    await s.start(RunActivity.run, RunPlan.ladderRun(0).guide);
    addTearDown(() => s.run.discard());
    s.move(1.4, 290);
    s.stand(60);
    s.move(2.5, 40);
    s.stand(60);
    expect(s.pauses, 0);
  });

  test('skipping into a timed step ends the automatic pause', () async {
    final s = Sim();
    const plan = IntervalPlan(id: 'speed', warmSec: 0, reps: 2, workSec: 0, workMeters: 400, restSec: 90, coolSec: 0);
    await s.start(RunActivity.run, plan);
    addTearDown(() => s.run.discard());
    s.move(3, 40);
    s.stand(40);
    expect(s.run.autoPaused, isTrue);
    s.run.skipStep();
    s.run.tick();
    expect(s.run.autoPaused, isFalse);
  });

  test('after 30 minutes it asks once', () async {
    final s = await sim();
    var asked = 0;
    s.run.onStill = () => asked++;
    s.move(3, 100);
    s.stand(1700);
    expect(s.run.askStill, isFalse);
    s.stand(200);
    expect(s.run.askStill, isTrue);
    s.run.dismissStill();
    s.stand(2000);
    s.move(3, 50);
    s.stand(2000);
    expect(asked, 1);
    expect(s.notices.where((n) => n == RunNoticeKind.stillRunning).length, 1);
  });

  test('the notice follows the pause', () async {
    final s = await sim();
    s.move(3, 100);
    s.stand(40);
    s.move(3, 40);
    s.stand(40);
    s.run.pause();
    expect(s.notices.where((n) => n != RunNoticeKind.gone),
        [RunNoticeKind.paused, RunNoticeKind.going, RunNoticeKind.paused]);
    expect(s.notices.last, RunNoticeKind.gone);
    expect(s.said, [true, false, true]);
  });

  test('recent pace does not count the wait', () async {
    final s = await sim();
    s.move(3, 100);
    s.stand(60);
    expect(s.run.recentSecPerKm, isNull);
    s.move(3, 20);
    expect(s.run.recentSecPerKm, closeTo(333, 40));
    expect(s.run.secPerKm, closeTo(333, 15));
  });

  test('a run over midnight', () async {
    final s = await sim(start: DateTime(2026, 5, 4, 23, 55));
    s.move(3, 240);
    s.stand(120);
    s.move(3, 240);
    report('stop across midnight', s);
    expect(s.run.activeSec, closeTo(480, 5));
    final session = fit.saveRun(s.run.result()!);
    expect(session.durationSec, 600);
    expect(session.day, DateTime(2026, 5, 4, 23, 55));
  });

  test('three hours stay fast and small', () async {
    for (final speed in [true, false]) {
      final s = await sim(speed: speed);
      final watch = Stopwatch()..start();
      for (var i = 0; i < 18; i++) {
        s.move(3, 570);
        s.stand(30);
      }
      watch.stop();
      report('3 hours with 18 stops, ${speed ? 'speed' : 'no speed'} (${watch.elapsedMilliseconds} ms)', s);
      expect(s.run.meters, closeTo(s.truthMeters, s.truthMeters * 0.01));
      expect(s.run.activeSec, closeTo(s.truthMoving, 90));
      expect(watch.elapsed.inSeconds, lessThan(20));
      expect(s.run.samples.length, lessThan(11000));
    }
    final d = AutoPause(AutoPauseRules.run);
    var t = DateTime(2026);
    for (var i = 0; i < 20000; i++) {
      t = t.add(const Duration(seconds: 1));
      d.add(AutoFix(10 + i * 3 * metre, 20, t));
    }
    expect(d.kept, lessThanOrEqualTo(AutoPause.keepSec + 1));
  });

  group('after the app was closed', () {
    late Directory dir;
    late FileRunJournal written;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('autopause');
      written = FileRunJournal(dir: () async => dir);
    });
    tearDown(() => dir.delete(recursive: true));

    Future<RunTracker> recovered(Sim s, DateTime now) async {
      await written.read();
      final journal = FileRunJournal(dir: () async => dir);
      final again = RunTracker(source: s.source, journal: journal, now: () => now, notice: (_, _) {});
      await again.recover();
      return again;
    }

    test('during an automatic pause', () async {
      final s = Sim(journal: written);
      await s.start();
      addTearDown(() => s.run.discard());
      s.move(3, 300);
      s.stand(120, jitter: 15);
      final again = await recovered(s, s.now.add(const Duration(hours: 5)));
      expect((again.phase, again.autoPaused), (RunPhase.paused, false));
      expect(again.activeSec, closeTo(s.run.activeSec, 2));
      expect(again.meters, closeTo(s.run.meters, 1));
    });

    test('after going on again', () async {
      final s = Sim(journal: written);
      await s.start();
      addTearDown(() => s.run.discard());
      s.move(3, 400);
      s.stand(120);
      s.move(3, 400);
      final again = await recovered(s, s.now);
      expect(again.activeSec, closeTo(800, 6));
      expect(again.meters, closeTo(s.run.meters, 1));
      expect(again.kmSplits.length, 2);
      expect(again.kmSplits[1], closeTo(s.run.kmSplits[1], 4));
    });
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  Future<void> tapOn(WidgetTester tester, Finder what) async {
    await Scrollable.ensureVisible(tester.element(what), alignment: 0.5);
    await settle(tester);
    await tester.tap(what);
    await settle(tester);
  }

  for (final (size, scale) in [
    (const Size(320, 640), 1.3),
    (const Size(320, 640), 1.6),
    (const Size(360, 780), 1.3),
    (const Size(393, 852), 1.0),
  ]) {
    testWidgets('run pages with the automatic pause fit $size at $scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
      fit.onboarded = true;
      fit.gamification = false;
      final s = Sim();
      RunTracker.instance = s.run;
      fit.goRun();
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      expect(tester.takeException(), isNull);

      await Scrollable.ensureVisible(tester.element(find.text(t.apTitle)), alignment: 0.5);
      await settle(tester);
      await tapOn(tester, find.text(t.apTitle));
      expect(fit.autoPauses('run'), isFalse);
      await tapOn(tester, find.text(t.apTitle));
      expect(fit.autoPauses('run'), isTrue);

      await tapOn(tester, find.bySemanticsLabel(t.runStart));
      final heard = <bool>[];
      final said = s.run.onAuto!;
      s.run.onAuto = (paused) {
        heard.add(paused);
        said(paused);
      };
      s.move(3, 60);
      s.stand(60);
      await settle(tester);
      expect(heard, [true]);
      expect(find.text(t.apPaused), findsOneWidget);
      expect(find.text(t.runPaused), findsOneWidget);
      expect(find.text(t.apFirst), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tapOn(tester, find.text(t.apChange));
      expect(fit.autoPauseHintSeen, isTrue);
      expect(find.text(runActivityName(RunActivity.hike)), findsWidgets);
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.text(t.apHint).last)).pop();
      await settle(tester);
      expect(find.text(t.apFirst), findsNothing);

      s.stand(1800);
      await settle(tester);
      expect(find.text(t.apStillTitle), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tapOn(tester, find.text(t.apGoOn));
      expect(s.run.autoPaused, isFalse);
      expect(find.text(t.apPaused), findsNothing);

      s.move(3, 60);
      s.stand(40);
      await settle(tester);
      s.run.pause();
      await settle(tester);
      expect(find.text(t.runPaused), findsOneWidget);
      expect(tester.takeException(), isNull);

      final saved = fit.saveRun(s.run.result()!);
      await s.run.discard();
      fit.openWorkout(saved);
      await settle(tester);
      expect(find.text(movingAndTotal(saved)!), findsOneWidget);
      expect(tester.takeException(), isNull);

      fit.pushRoute('preferences/training');
      await settle(tester);
      tester.takeException();
      await tester.scrollUntilVisible(find.text(t.apFor('Run, Ride')), 200, scrollable: find.byType(Scrollable).first);
      await settle(tester);
      expect(tester.takeException(), isNull);
      await Scrollable.ensureVisible(tester.element(find.text(t.apTitle)), alignment: 0.5);
      await settle(tester);
      await tester.tap(find.text(t.apTitle));
      await settle(tester);
      expect(find.text(t.apHint), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
      RunTracker.instance = RunTracker();
    });
  }

  test('the result line shows only when moving and total differ', () {
    final end = DateTime(2026, 5, 4, 8);
    expect(movingAndTotal(fit.logActivity('outdoor-run', end: end, sec: 1880, km: 5)), isNull);
    final session = fit.sessions.single..durationSec = 2045;
    expect(movingAndTotal(session), 'Moving 31:20, total 34:05');
  });

  test('a paused run exports its moving time to fit files', () async {
    final s = Sim();
    await s.start();
    addTearDown(() => s.run.discard());
    s.move(3, 300);
    s.stand(120);
    s.run.pause();
    final session = fit.saveRun(s.run.result()!);
    expect(gpxOf(session), contains('<trkpt'));
    expect(workoutFit(session).length, greaterThan(100));
  });

  test('the choice is saved, in backups, and cleared by reset', () async {
    expect([for (final a in RunActivity.values) fit.autoPauses(a.name)], [true, false, false, true]);
    expect(fit.toJson().containsKey('autoPause'), isFalse);
    fit.setAutoPause('walk', true);
    fit.setAutoPause('ride', false);
    fit.seeAutoPauseHint();
    final back = fit.exportJson();
    fit.resetAllData();
    expect(fit.autoPauses('walk'), isFalse);
    expect(fit.autoPauseHintSeen, isFalse);
    expect(fit.importJson(back), isTrue);
    expect([for (final a in RunActivity.values) fit.autoPauses(a.name)], [true, true, false, false]);
    expect(fit.autoPauseHintSeen, isTrue);
  });
}
