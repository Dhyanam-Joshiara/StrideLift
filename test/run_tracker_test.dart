import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeSource implements RunSource {
  RunPermission permission = RunPermission.granted;
  StreamController<RunFix> fixes = StreamController.broadcast(sync: true);

  @override
  Future<RunPermission> ensurePermission() async => permission;

  @override
  Stream<RunFix> watch({required String title, required String text}) => fixes.stream;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory dir;
  late FakeSource source;
  late DateTime now;
  late RunTracker run;
  const metre = 1 / 111195.0;

  RunTracker make() => RunTracker(source: source, journal: FileRunJournal(dir: () async => dir), now: () => now);

  void move(double from, double metres, int seconds, {double accuracy = 5}) {
    for (var i = 1; i <= seconds; i++) {
      now = now.add(const Duration(seconds: 1));
      source.fixes.add(RunFix(10 + (from + metres * i / seconds) * metre, 20, now, accuracy: accuracy, altitude: 100));
    }
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    dir = await Directory.systemTemp.createTemp('run');
    source = FakeSource();
    now = DateTime(2026, 5, 4, 7);
    run = make();
  });

  tearDown(() async {
    await run.discard();
    await dir.delete(recursive: true);
  });

  Future<void> start([RunActivity a = RunActivity.run]) => run.start(a, title: 'Run', text: 'x');

  test('a steady run measures distance, pace and kilometre splits', () async {
    final spoken = <(int, int)>[];
    run.onSplit = (n, sec, miles) {
      if (!miles) spoken.add((n, sec));
    };
    await start();
    move(0, 2500, 750);
    expect(run.meters, closeTo(2500, 15));
    expect(run.activeSec, 750);
    expect(run.secPerKm, closeTo(300, 3));
    expect(run.recentSecPerKm, closeTo(300, 5));
    expect(run.kmSplits.length, 2);
    expect(run.kmSplits.first, closeTo(301, 4));
    expect(spoken.map((e) => e.$1), [1, 2]);
  });

  test('bad fixes and impossible jumps never add distance', () async {
    await start();
    move(0, 100, 30);
    final before = run.meters;
    now = now.add(const Duration(seconds: 1));
    source.fixes.add(RunFix(10.5, 20, now, accuracy: 5));
    source.fixes.add(RunFix(10 + 105 * metre, 20, now, accuracy: 90));
    source.fixes.add(RunFix(double.nan, 20, now, accuracy: 5));
    expect(run.meters, before);
  });

  test('standing still does not add distance', () async {
    await start();
    move(0, 100, 30);
    final before = run.meters;
    for (var i = 0; i < 120; i++) {
      now = now.add(const Duration(seconds: 1));
      source.fixes.add(RunFix(10 + (100 + (i.isEven ? 1 : -1)) * metre, 20, now, accuracy: 5));
    }
    expect(run.meters, closeTo(before, 4));
  });

  test('pausing stops the clock and moving while paused is not counted', () async {
    await start();
    move(0, 500, 150);
    run.pause();
    move(500, 1000, 300);
    expect(run.activeSec, 150);
    await run.resume(title: 'Run', text: 'x');
    move(1500, 500, 150);
    expect(run.activeSec, 300);
    expect(run.meters, closeTo(1000, 15));
    final r = run.result()!;
    expect(r.build!.meters, closeTo(run.meters, 1));
    expect(r.build!.movingSec, closeTo(300, 6));
  });

  test('without permission nothing starts', () async {
    source.permission = RunPermission.denied;
    expect(await run.start(RunActivity.run, title: 'Run', text: 'x'), RunPermission.denied);
    expect(run.active, isFalse);
  });

  test('double tapping start does not start twice', () async {
    final both = await Future.wait([
      run.start(RunActivity.run, title: 'a', text: 'x'),
      run.start(RunActivity.ride, title: 'b', text: 'x'),
    ]);
    expect(both, everyElement(RunPermission.granted));
    expect(run.activity, RunActivity.run);
  });

  test('a run survives the app being killed', () async {
    await start(RunActivity.hike);
    move(0, 1200, 600);
    run.pause();
    await run.resume(title: 'Run', text: 'x');
    move(1200, 600, 300);
    final meters = run.meters, sec = run.activeSec;
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final journal = FileRunJournal(dir: () async => dir);
    while ((await journal.read())!.samples.length < run.samples.length) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }

    final again = make();
    await again.recover();
    expect(again.phase, RunPhase.paused);
    expect(again.activity, RunActivity.hike);
    expect(again.recovered, isTrue);
    expect(again.meters, closeTo(meters, 0.5));
    expect(again.activeSec, closeTo(sec, 3));
    final lastFix = again.samples.last.time;
    now = now.add(const Duration(hours: 9));
    expect(again.result()!.end, lastFix);
    await again.discard();
    expect(await journal.read(), isNull);
  });

  test('a torn last line in the journal is skipped', () {
    final saved = FileRunJournal.parse([
      '["a","run",1000]',
      '["s",10.0,20.0,2000,null,0]',
      '["s",10.0,20.',
    ]);
    expect(saved!.samples.length, 1);
    expect(saved.activeMs, 1000);
    expect(FileRunJournal.parse(['garbage']), isNull);
  });

  test('a finished run lands in history with route, time and calories, and survives a reload', () async {
    fit.addBodyweight(70);
    await start();
    move(0, 5000, 1500);
    final s = fit.saveRun(run.result()!);
    expect(fit.sessions, [s]);
    expect(s.exercises.single.id, 'outdoor-run');
    expect(s.exercises.single.sets.single.km, closeTo(5, 0.03));
    expect(s.route!.kmSplits.length, greaterThanOrEqualTo(4));
    expect(fit.cardioKcal(s, s.exercises.single)!.active, closeTo(350, 8));
    final back = fit.exportJson();
    fit.resetAllData();
    expect(fit.importJson(back), isTrue);
    expect(fit.sessions.single.route!.length, closeTo(5000, 60));
  });

  test('no GPS at all still saves the time', () async {
    await start();
    now = now.add(const Duration(minutes: 20));
    final s = fit.saveRun(run.result()!);
    expect(s.route, isNull);
    expect(s.exercises.single.sets.single.sec, 1200);
    expect(s.exercises.single.sets.single.km, isNull);
  });

  test('a tap by mistake is too short to save', () async {
    await start();
    now = now.add(const Duration(seconds: 4));
    expect(run.result(), isNull);
  });

  test('sports and rides get calories', () {
    fit.addBodyweight(70);
    final game = fit.logActivity('football', end: DateTime.now(), sec: 3600);
    expect(fit.cardioKcal(game, game.exercises.single)!.active, 420);
    final ride = fit.logActivity('outdoor-cycling', end: DateTime.now(), sec: 3600, km: 20);
    expect(fit.cardioKcal(ride, ride.exercises.single)!.active, 490);
  });

  test('the journal keeps elevation and segments', () async {
    final j = FileRunJournal(dir: () async => dir);
    final at = DateTime(2026, 1, 1, 8);
    await j.begin('ride', at);
    await j.sample(RouteSample(1.5, 2.5, time: at.add(const Duration(seconds: 5)), ele: 42, seg: 3));
    final r = (await j.read())!;
    expect((r.activity, r.samples.single.ele, r.samples.single.seg, r.activeMs), ('ride', 42, 3, 5000));
  });
}
