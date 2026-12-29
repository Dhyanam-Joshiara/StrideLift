import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/run_details.dart';
import 'package:gymmane/models/run_line.dart';
import 'package:gymmane/models/run_rival.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/interval_sheet.dart';
import 'package:gymmane/screens/run_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_photos.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/ground.dart';
import 'package:gymmane/widgets/look/line_track.dart';
import 'package:gymmane/widgets/look/look_icon.dart';
import 'package:gymmane/widgets/run_live.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeSource implements RunSource {
  final fixes = StreamController<RunFix>.broadcast(sync: true);

  @override
  Future<RunPermission> ensurePermission() async => RunPermission.granted;

  @override
  Stream<RunFix> watch({required String title, required String text}) => fixes.stream;
}

class NoJournal implements RunJournal {
  @override
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan}) async {}
  @override
  Future<void> step(int index, double fromSec, double fromMeters) async {}
  @override
  Future<void> sample(RouteSample s) async {}
  @override
  Future<void> mark({required bool paused, required DateTime at}) async {}
  @override
  Future<void> auto({required DateTime at, DateTime? stoppedAt}) async {}
  @override
  Future<SavedRun?> read() async => null;
  @override
  Future<void> clear() async {}
}

class Walker {
  Walker() : now = todayDate().add(const Duration(hours: 12)) {
    run = RunTracker(source: source, journal: NoJournal(), now: () => now, notice: (_, _) {});
  }

  final source = FakeSource();
  late final RunTracker run;
  DateTime now;
  double at = 0;

  Future<void> start([RunActivity a = RunActivity.run, IntervalPlan? plan]) => run.start(a, title: 'Run', text: 'x', plan: plan);

  void go(double metres, double secPerKm, {bool fixes = true}) {
    final v = 1000 / secPerKm;
    for (var left = metres; left > 0; left -= v) {
      now = now.add(const Duration(seconds: 1));
      at += v;
      if (fixes) source.fixes.add(RunFix(10 + at / 111195.0, 20, now, accuracy: 5, altitude: 100, speed: v));
      run.tick();
    }
  }

  void wait(int seconds) {
    for (var i = 0; i < seconds; i++) {
      now = now.add(const Duration(seconds: 1));
      run.tick();
    }
  }

  void stand(int seconds) {
    for (var i = 0; i < seconds; i++) {
      now = now.add(const Duration(seconds: 1));
      source.fixes.add(RunFix(10 + at / 111195.0, 20, now, accuracy: 5, altitude: 100, speed: 0));
      run.tick();
    }
  }
}

List<String> names(RunBoard b) => [
      for (final s in b.frame.value.stops) '${s.title}${s.time.isEmpty ? '' : ' ${s.time}'}${s.tag.isEmpty ? '' : ' ${s.tag}'}',
    ];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    fit.setUnits('kg');
    fit
      ..onboarded = true
      ..gamification = false;
    Store.instance.setNote(RunLive.viewNote, 'line');
  });

  RunLine line(double meters, int sec, List<int> splits, {RunTarget? target, double? pace, int every = 1, double unit = 1000}) =>
      RunLine.of(meters: meters, sec: sec, splits: splits, unit: unit, every: every, target: target, pace: pace);

  group('the line', () {
    test('without a target two stops are ahead and the end is open', () {
      final l = line(3400, 1266, [380, 372, 368]);
      expect([for (final m in l.done) m.n], [1, 2, 3]);
      expect([for (final m in l.ahead) m.n], [4, 5]);
      expect(l.open, isTrue);
      expect(l.at, closeTo(0.4, 0.001));
      expect([for (final m in l.done) m.best], [false, false, true]);
    });

    test('in the first 100 metres there is only the first stop', () {
      expect(line(40, 15, []).ahead.map((m) => m.n), [1]);
      expect(line(140, 50, []).ahead.map((m) => m.n), [1, 2]);
    });

    test('a distance target ends the line at the finish', () {
      final l = line(3400, 1266, [380, 372, 368], target: const RunTarget.distance(5200));
      expect([for (final m in l.ahead) (m.kind, m.n)], [(RunMarkKind.unit, 4), (RunMarkKind.unit, 5), (RunMarkKind.finish, 0)]);
      expect(l.open, isFalse);
      final last = line(5100, 1900, [380, 372, 368, 365, 380], target: const RunTarget.distance(5200));
      expect(last.next!.kind, RunMarkKind.finish);
      expect(last.at, closeTo(0.5, 0.001));
    });

    test('a round distance has no stop right before the finish', () {
      final l = line(3400, 1266, [380, 372, 368], target: const RunTarget.distance(5000));
      expect([for (final m in l.ahead) (m.kind, m.n)], [(RunMarkKind.unit, 4), (RunMarkKind.finish, 0)]);
    });

    test('a time target puts the finish where the pace leads', () {
      final l = line(3000, 1080, [360, 360, 360], target: const RunTarget.time(2400), pace: 360);
      expect(l.end, closeTo(6667, 1));
      expect([for (final m in l.ahead) m.n], [4, 5, 6, 0]);
      final done = line(6660, 2399, [360, 360, 360, 360, 360, 360], target: const RunTarget.time(2400), pace: 360);
      expect(done.at, greaterThan(0.98));
      final unknown = line(10, 4, [], target: const RunTarget.time(2400));
      expect(unknown.ahead.last.kind, RunMarkKind.finish);
      expect(unknown.end, isNull);
    });

    test('small changes of the pace do not move the finish, large ones do', () {
      expect(RunLine.steadyEnd(6000, 6300, 3000), 6000);
      expect(RunLine.steadyEnd(6000, 7200, 3000), 7200);
      expect(RunLine.steadyEnd(6000, 6060, 5950), 6060);
    });

    test('rides stop every 5 kilometres', () {
      final l = line(12500, 1800, List.filled(12, 144), every: 5);
      expect([for (final m in l.done) (m.n, m.sec)], [(5, 720), (10, 720)]);
      expect(l.next!.n, 15);
      expect(l.at, closeTo(0.5, 0.001));
    });

    test('the other runner has the same scale and waits at the edge', () {
      final l = line(3400, 1266, [380, 372, 368]);
      expect(ghostOffset(l, 3400, 3320), closeTo(-0.08, 0.001));
      expect(ghostOffset(l, 3400, 900), -1);
      expect(ghostOffset(l, 3400, 9000), 1);
    });

    test('longer bars are faster, equal ones are all the same', () {
      expect(barShare(1 / 380, 1 / 380, 1 / 360), closeTo(0.35, 0.001));
      expect(barShare(1 / 360, 1 / 380, 1 / 360), 1);
      expect(barShare(1, 1, 1), 0.7);
    });
  });

  group('a run on the line', () {
    test('kilometres, the fastest one and the other runner', () async {
      final w = Walker();
      await w.start();
      addTearDown(w.run.discard);
      w.run.race = RivalRace(RunRival(date: DateTime(2026, 6, 9), meters: 5000, sec: 1900));
      final board = RunBoard(w.run);
      expect(board.next.value.long, 'Next stop km 1, in 1 km');
      expect(board.here.value.mark, NowMark.lost);
      w.go(1000, 380);
      w.go(1000, 372);
      w.go(1000, 360);
      w.go(400, 355);
      board.read();
      expect(names(board).sublist(2), ['km 3 6:00 fastest', 'You are here', 'km 4', 'km 5']);
      expect(board.next.value.long, 'Next stop km 4, in 600 m');
      expect(board.here.value.time, startsWith('2:2'));
      expect(board.here.value.below, '5:55 per km, faster');
      expect(board.here.value.good, isTrue);
      expect(board.here.value.ghost, lessThan(0));
      expect(board.frame.value.ghost, const LineGhost('T'));
      expect(board.rival.value!.text, contains('ahead of'));
      board.dispose();
    });

    test('a race today has its name and its finish, with the time when you cross it', () async {
      fit.saveRace(GoalRace('r', name: 'Park run', date: todayDate(), km: 2.2));
      final w = Walker();
      await w.start();
      addTearDown(w.run.discard);
      final board = RunBoard(w.run);
      w.run.addListener(board.read);
      w.go(1500, 360);
      expect(board.frame.value.name, 'Park run');
      expect(names(board), ['km 1 6:01', 'You are here', 'km 2', 'Finish, 2.2 km about 13 min']);
      expect(board.frame.value.openEnd, isFalse);
      w.go(600, 360);
      expect(board.next.value.long, startsWith('Finish in '));
      w.go(300, 360);
      expect(board.next.value.long, 'You reached the finish');
      final done = board.frame.value.stops.firstWhere((s) => s.id == 'finish');
      expect(done.state, StopState.done);
      expect(done.time, startsWith('13:1'));
      expect(board.frame.value.openEnd, isTrue);
      w.run.removeListener(board.read);
      board.dispose();
    });

    test('a planned easy run by the clock keeps its kilometres', () async {
      final w = Walker();
      await w.start(RunActivity.run, const IntervalPlan.guided([RunStep(RunStepKind.rest, sec: 1200)]));
      addTearDown(w.run.discard);
      final board = RunBoard(w.run);
      w.go(2400, 400);
      board.read();
      expect(names(board).first, startsWith('km 1'));
      expect(names(board).last, 'Finish, 20 min about 3 km');
      expect(board.frame.value.banner, isFalse);
      w.go(700, 400);
      board.read();
      expect(board.next.value.long, t.rpRunDone);
      expect(board.frame.value.openEnd, isTrue);
      board.dispose();
    });

    test('intervals stand on the line step by step', () async {
      final w = Walker();
      await w.start(RunActivity.run, const IntervalPlan(id: 'speed', warmSec: 60, reps: 2, workMeters: 400, workSec: 0, restSec: 60, coolSec: 60));
      addTearDown(w.run.discard);
      final board = RunBoard(w.run);
      w.go(200, 300);
      w.go(200, 300);
      board.read();
      expect(names(board), ['Warm-up 200 m', 'You are here', 'Easy 1:00', 'Push 2 of 2 400 m', 'Cool-down 1:00', 'Finish']);
      expect(board.frame.value.next, isFalse);
      expect(board.here.value.at, closeTo(0.5, 0.05));
      w.go(1500, 300);
      board.read();
      expect(board.frame.value.stops.last.id, 'now');
      expect(names(board)[1], matches(r'^Push 1 of 2 [12]:\d\d$'));
      board.dispose();
    });

    test('pause, standing still and lost GPS have their own sign', () async {
      final w = Walker();
      await w.start();
      addTearDown(w.run.discard);
      final board = RunBoard(w.run);
      w.go(300, 360);
      board.read();
      expect((board.frame.value.state, board.here.value.mark), (RunSignal.recording, NowMark.here));
      w.stand(60);
      board.read();
      expect((board.frame.value.state, board.here.value.mark), (RunSignal.resting, NowMark.paused));
      w.run.goNow();
      w.wait(40);
      board.read();
      expect((board.frame.value.state, board.here.value.mark), (RunSignal.weak, NowMark.lost));
      w.run.pause();
      board.read();
      expect((board.frame.value.state, board.here.value.mark), (RunSignal.paused, NowMark.paused));
      board.dispose();
    });

    test('years of workouts and 42 kilometres do not slow a second down', () async {
      for (var d = 1800; d > 0; d--) {
        if (d % 2 == 0) {
          fit.sessions.add(LoggedSession(shiftDays(todayDate(), -d), 3000, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)])]));
        }
        if (d % 6 == 1) {
          fit.sessions.add(LoggedSession(shiftDays(todayDate(), -d), 1800, [LoggedExercise('outdoor-run', 'Run', 'quads', [LoggedSet(0, 0, sec: 1800, km: 5)])]));
        }
      }
      fit.saveRace(GoalRace('r', name: 'Marathon', date: todayDate(), km: 42.195));
      final w = Walker();
      await w.start();
      addTearDown(w.run.discard);
      w.go(41000, 330);
      final board = RunBoard(w.run);
      final watch = Stopwatch()..start();
      for (var i = 0; i < 200; i++) {
        board.read();
      }
      expect(fit.sessions, hasLength(1200));
      expect(watch.elapsedMicroseconds / 200, lessThan(2500));
      board.dispose();
    });

    test('miles for people who use miles', () async {
      fit.setUnits('lb');
      final w = Walker();
      await w.start();
      addTearDown(w.run.discard);
      final board = RunBoard(w.run);
      w.go(1609 * 1.5, 370);
      board.read();
      expect(names(board).first, startsWith('mile 1'));
      expect(board.next.value.long, 'Next stop mile 2, in 0.5 mi');
      board.dispose();
    });
  });

  Future<void> settle(WidgetTester tester, [int times = 6]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> open(WidgetTester tester, Walker w, {Size size = const Size(393, 852), double scale = 1}) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    RunPhotos.instance = RunPhotos(supported: true);
    RunTracker.instance = w.run;
    fit.goRun();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
  }

  Future<void> close(WidgetTester tester, Walker w) async {
    await tester.pumpWidget(const SizedBox());
    await w.run.discard();
    await tester.pump(const Duration(seconds: 10));
    RunTracker.instance = RunTracker(source: FakeSource(), journal: NoJournal());
    RunPhotos.instance = RunPhotos();
  }

  testWidgets('a second repaints the clock and the row you are in, not the page', (tester) async {
    final w = Walker();
    await w.start();
    w.go(41300, 330);
    await open(tester, w);

    final painted = <RenderObject, int>{};
    int times(Finder f) => painted[tester.renderObject(f)] ?? 0;
    debugOnProfilePaint = (r) => painted.update(r, (n) => n + 1, ifAbsent: () => 1);
    addTearDown(() => debugOnProfilePaint = null);
    final built = <String, int>{};
    debugOnRebuildDirtyWidget = (e, _) => built.update('${e.widget.runtimeType}', (n) => n + 1, ifAbsent: () => 1);
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    final watch = Stopwatch()..start();
    for (var i = 0; i < 20; i++) {
      w.go(1000 / 330, 330);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    }
    watch.stop();
    debugOnRebuildDirtyWidget = null;
    debugOnProfilePaint = null;
    final count = painted.values.fold(0, (a, b) => a + b) / 20;
    for (final still in [find.text(t.runPause), find.text('km 41'), find.text(t.rlEveryKm), find.text('42.2 km')]) {
      if (still.evaluate().isNotEmpty) expect(times(still), 0);
    }
    expect(find.byElementPredicate((e) => e.renderObject is RenderBox && painted.containsKey(e.renderObject) && e.widget is Ground), findsNothing);
    expect(times(find.descendant(of: find.byType(RunStatRow), matching: find.byType(FittedBox)).first), 20);
    expect(count, lessThan(60));
    for (final quiet in ['RunScreen', 'RunLive', 'Ground', 'LineTrack', 'LineTrackView', '_LineRow', 'HoldButton']) {
      expect(built.keys, isNot(contains(quiet)));
    }
    expect(watch.elapsedMilliseconds / 20, lessThan(120));
    await close(tester, w);
  });

  testWidgets('finish needs a hold, the lock needs a hold, the route is one tap away and remembered', (tester) async {
    final semantics = tester.ensureSemantics();
    final w = Walker();
    await w.start();
    w.go(1400, 360);
    fit.setMapOn(false);
    await open(tester, w);
    await tester.tap(find.bySemanticsLabel(t.runFinish));
    await settle(tester);
    expect(w.run.phase, RunPhase.running);

    await tester.tap(find.bySemanticsLabel(t.lockWorkout));
    await settle(tester);
    expect(find.bySemanticsLabel(t.runPause), findsNothing);
    await tester.tap(find.bySemanticsLabel(t.rlShowRoute), warnIfMissed: false);
    await tester.tap(find.bySemanticsLabel(t.holdToUnlock));
    await settle(tester);
    expect(find.text('km 1'), findsOneWidget);
    expect(find.bySemanticsLabel(t.runPause), findsNothing);
    final hold = await tester.startGesture(tester.getCenter(find.bySemanticsLabel(t.holdToUnlock)));
    await settle(tester);
    await hold.up();
    await settle(tester);

    await tester.tap(find.bySemanticsLabel(t.rlShowRoute));
    await settle(tester);
    expect(find.text('km 1'), findsNothing);
    expect(Store.instance.note(RunLive.viewNote), 'route');
    expect(find.byWidgetPredicate((x) => x is CustomPaint && x.painter is LiveRoutePainter), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(t.rlShowLine));
    await settle(tester);
    expect(find.text('km 1'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(t.runPause));
    await settle(tester);
    expect(w.run.phase, RunPhase.paused);
    expect(find.bySemanticsLabel(t.runDiscard), findsOneWidget);
    final done = await tester.startGesture(tester.getCenter(find.bySemanticsLabel(t.runFinish)));
    await settle(tester);
    await done.up();
    await settle(tester);
    expect(fit.sessions, hasLength(1));
    expect(fit.route, 'workout');
    semantics.dispose();
    await close(tester, w);
  });

  for (final (size, scale) in const [(Size(320, 640), 1.6), (Size(320, 568), 1.0), (Size(360, 780), 1.3), (Size(393, 852), 1.0), (Size(820, 1180), 1.0), (Size(800, 360), 1.0)]) {
    testWidgets('every state of a run fits ${size.width.round()}x${size.height.round()} at $scale', (tester) async {
      fit.autoPauseHintSeen = false;
      fit.logActivity('outdoor-run', end: DateTime.now().subtract(const Duration(days: 9)), sec: 1800, km: 5);
      fit.saveRace(GoalRace('r', name: 'The Great City Marathon of the North', date: todayDate(), km: 42.195));
      final w = Walker();
      await open(tester, w, size: size, scale: scale);
      expect(find.byType(RunScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
      await w.start();
      await settle(tester);
      expect(tester.takeException(), isNull);
      w.run.race = RivalRace(fit.rivalFor('outdoor-run')!);
      w.go(12300, 340);
      await settle(tester);
      expect(tester.takeException(), isNull);
      w.stand(60);
      await settle(tester);
      expect(find.text(t.apFirst), findsOneWidget);
      expect(tester.takeException(), isNull);
      w.stand(1800);
      await settle(tester);
      expect(find.text(t.apStillTitle), findsOneWidget);
      expect(tester.takeException(), isNull);
      w.run.goNow();
      w.run.pause();
      await settle(tester);
      expect(tester.takeException(), isNull);
      await w.run.discard();
      await w.start(RunActivity.run, IntervalPlan.presets.first);
      w.go(1700, 400);
      await settle(tester);
      expect(find.byType(IntervalBanner), findsOneWidget);
      expect(tester.takeException(), isNull);
      await w.run.discard();
      await w.start(RunActivity.ride);
      w.go(math.pi * 10000, 150);
      await settle(tester);
      expect(tester.takeException(), isNull);
      expect(LookIcons.all, isNotEmpty);
      await close(tester, w);
    });
  }
}
