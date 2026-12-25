import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/race_data.dart';
import 'package:gymmane/models/race_plan.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuietSource implements RunSource {
  final fixes = StreamController<RunFix>.broadcast(sync: true);
  int asked = 0;

  @override
  Future<RunPermission> ensurePermission() async {
    asked++;
    return RunPermission.granted;
  }

  @override
  Stream<RunFix> watch({required String title, required String text}) => fixes.stream;
}

class KeptJournal extends FileRunJournal {
  KeptJournal(Directory dir) : super(dir: () async => dir);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory dir;
  late KeptJournal journal;
  late QuietSource source;
  var now = DateTime(2026, 5, 4, 7);

  RunTracker tracker() => RunTracker(
      source: source, journal: journal, now: () => now, autoPauses: (_) => true, notice: (_, _) {});

  void wait(int sec) => now = now.add(Duration(seconds: sec));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    dir = Directory.systemTemp.createTempSync('stations');
    journal = KeptJournal(dir);
    source = QuietSource();
    now = DateTime(2026, 5, 4, 7);
  });

  tearDown(() async {
    fit.persistNow();
    await journal.read();
    dir.deleteSync(recursive: true);
  });

  final race = RacePlan.raceMix(StationClass.men);

  Future<RunTracker> started({bool indoor = true}) async {
    final run = tracker();
    await run.start(RunActivity.run, title: 'x', text: 'y', plan: race.guide(indoor: indoor));
    return run;
  }

  test('inside: no location, one button ends every part, and the race is saved part by part', () async {
    final run = await started();
    expect(source.asked, 0);
    for (var i = 0; i < 8; i++) {
      expect(run.guide!.step!.kind, RunStepKind.work);
      wait(300 + i);
      run.tick();
      expect(run.guide!.step!.kind, RunStepKind.work);
      run.skipStep();
      expect(run.guide!.stationOf(run.guide!.step)!.id, Station.values[i].id);
      wait(200 + i);
      run.tick();
      run.skipStep();
    }
    expect(run.guide!.finished, isTrue);
    expect(run.km, 8);
    final s = fit.saveRun(run.result()!);
    await run.discard();
    expect(s.exercises.first.id, 'running');
    expect(s.exercises.first.sets.map((x) => (x.km, x.sec)), [for (var i = 0; i < 8; i++) (1.0, 300 + i)]);
    expect(s.exercises.skip(1).map((e) => e.id), Station.values.map((x) => x.id));
    final push = s.exercises[2].sets.single;
    expect((push.weight, push.sec), (152, 201));
    expect((s.exercises.last.sets.single.reps, s.exercises.last.sets.single.weight), (100, 6));
    expect(s.run!.laps, hasLength(16));
    final back = LoggedSession.fromJson(s.toJson());
    expect(back.run!.stations.map((x) => x.id), Station.values.map((x) => x.id));
    expect(back.run!.laps.last.kind, RunStepKind.station);
  });

  test('broken runs do not count as a long run or as a race time', () async {
    final run = await started();
    for (var i = 0; i < 16; i++) {
      wait(240);
      run.skipStep();
    }
    fit.saveRun(run.result()!);
    await run.discard();
    expect(fit.isRunSession(fit.sessions.last), isTrue);
    expect(fit.longestRunBefore(DateTime(2026, 5, 5)), isNull);
    expect(fit.effortsOf(fit.sessions.last), isEmpty);
    expect(fit.plainRuns, isEmpty);
  });

  test('a wrong tap can be taken back, also after the app was closed', () async {
    final run = await started();
    wait(100);
    run.skipStep();
    wait(3);
    run.backStep();
    expect((run.guide!.index, run.km, run.guide!.fromSec), (0, 0, 0));
    wait(200);
    run.skipStep();
    wait(50);
    run.skipStep();
    wait(20);
    run.backStep();
    run.changeStation(0, const StationTarget('straight-arm-pulldown', reps: 60));
    await journal.read();
    final other = tracker();
    await other.recover();
    expect((other.phase, other.indoor, other.recovered), (RunPhase.paused, true, true));
    expect(other.guide!.index, 1);
    expect(other.guide!.ends.map((e) => (e.step, e.sec)), [(1, 303.0)]);
    expect(other.guide!.stationOf(other.guide!.step)!.id, 'straight-arm-pulldown');
    expect(other.km, 1);
    expect(other.activeSec, greaterThanOrEqualTo(303));
    await other.resume(title: 'x', text: 'y');
    wait(90);
    other.skipStep();
    expect(other.guide!.laps().last.sec, greaterThan(80));
    expect(source.asked, 0);
    await run.discard();
    await other.discard();
  });

  test('outside: the kilometre ends by itself and standing at a station never pauses the clock', () async {
    final run = await started(indoor: false);
    expect(source.asked, 1);
    var lat = 10.0;
    RunFix fix() => RunFix(lat, 20, now, accuracy: 5, speed: 3);
    run.add(fix());
    var steps = 0;
    while (run.guide!.index == 0 && steps++ < 500) {
      wait(3);
      lat += 9 / 111195;
      run.add(fix());
    }
    expect(run.guide!.index, 1);
    expect(steps, inInclusiveRange(108, 116));
    for (var i = 0; i < 100; i++) {
      wait(3);
      run.add(RunFix(lat, 20, now, accuracy: 5, speed: 0));
      run.tick();
    }
    expect(run.autoPaused, isFalse);
    final at = run.activeSec;
    run.skipStep();
    expect(run.guide!.ends.last.sec, closeTo(at, 1));
    final result = run.result()!;
    expect(result.kmSplits, isEmpty);
    expect(result.indoor, isFalse);
    final s = fit.saveRun(result);
    expect(s.exercises.map((e) => e.id), ['outdoor-run', 'skierg']);
    expect(s.exercises.first.sets.single.km, closeTo(1, .02));
    expect(s.route, isNotNull);
    await run.discard();
  });

  test('stopping early keeps what was done', () async {
    final run = await started();
    wait(300);
    run.skipStep();
    wait(100);
    final s = fit.saveRun(run.result()!);
    expect(s.exercises.map((e) => e.id), ['running', 'skierg']);
    expect(s.exercises.last.sets.single.sec, 100);
    await run.discard();
  });
}

class NoJournal implements RunJournal {
  @override
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan}) async {}
  @override
  Future<void> step(int index, double fromSec, double fromMeters) async {}
  @override
  Future<void> sample(s) async {}
  @override
  Future<void> mark({required bool paused, required DateTime at}) async {}
  @override
  Future<void> auto({required DateTime at, DateTime? stoppedAt}) async {}
  @override
  Future<SavedRun?> read() async => null;
  @override
  Future<void> clear() async {}
}
