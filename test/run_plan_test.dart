import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/best_efforts.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/run_details.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/interval_sheet.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/calendar_card.dart';
import 'package:gymmane/widgets/run_after_cards.dart';
import 'package:gymmane/widgets/run_plan_parts.dart';
import 'package:gymmane/widgets/shoe_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'run_tracker_test.dart' show FakeSource;

bool never(DateTime d) => false;

DateTime day(int by) => shiftDays(todayDate(), by);

LoggedSession ran(int daysAgo, {double km = 5, int minutes = 30, Map<int, double>? efforts}) {
  final s = LoggedSession(atClock(day(-daysAgo), 12, 0), minutes * 60,
      [LoggedExercise('outdoor-run', 'Run', 'quads', [LoggedSet(0, 0, sec: minutes * 60, km: km)])],
      route: efforts == null
          ? null
          : RouteTrack(const [RoutePoint(10, 20, t: 0), RoutePoint(10.05, 20, t: 1800)],
              kmSplits: const [360, 360, 360, 360, 360], efforts: efforts));
  fit.sessions
    ..add(s)
    ..sort((a, b) => a.date.compareTo(b.date));
  fit.persistNow();
  return s;
}

RunPlan daily(RunGoal goal, {DateTime? race}) {
  final w = todayDate().weekday;
  final days = [w, w % 7 + 1, (w + 2) % 7 + 1];
  return RunPlan(goal: goal, days: days, from: todayDate(), race: race);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  group('plans', () {
    test('every plan has its weeks, and the beginner one ends at 30 minutes', () {
      for (final e in kRunFactors.entries) {
        expect(e.value, hasLength(e.key.weeks));
        expect(e.value.reduce(math.max), 1);
      }
      expect(kRunLadder, hasLength(RunGoal.first5k.weeks));
      int running(({int reps, int run, int walk}) l) => l.reps * l.run;
      for (var i = 1; i < kRunLadder.length; i++) {
        expect(running(kRunLadder[i]), greaterThan(running(kRunLadder[i - 1])));
      }
      expect((kRunLadder.first.run, kRunLadder.first.walk, running(kRunLadder.last)), (60, 90, 1800));
    });

    test('minutes follow the week factor', () {
      expect(RunPlan.longMinutes(RunGoal.marathon, 3, 1), 160);
      expect(RunPlan.longMinutes(RunGoal.half, 5, 1), 105);
      expect(RunPlan.longMinutes(RunGoal.tenK, 3, .7), 40);
      expect(RunPlan.easyMinutes(RunGoal.tenK, 3, .45), 25);
      for (final g in kRunFactors.keys) {
        for (var n = 3; n <= 5; n++) {
          for (final f in kRunFactors[g]!) {
            expect(RunPlan.easyMinutes(g, n, f) % 5, 0);
            expect(RunPlan.longMinutes(g, n, f), greaterThanOrEqualTo(RunPlan.easyMinutes(g, n, f)));
          }
        }
      }
    });

    test('the race lands in the last week with nothing hard before it', () {
      final today = DateTime(2026, 3, 4);
      final race = addDays(runMonday(today), 7 * 9 + 5);
      final at = RunPlan.fitTo(RunGoal.tenK, today, race: race);
      expect((at.start, at.first), (PlanStart.now, 0));
      final p = RunPlan(goal: RunGoal.tenK, days: RunPlan.usualDays[4]!, from: at.from, first: at.first, race: race);
      final first = p.weekRuns(runMonday(today), never);
      expect(first.every((r) => !r.day.isBefore(today)), isTrue);
      final last = p.weekRuns(runMonday(race), never);
      expect(last.last.run.kind, RunKind.race);
      expect(last.last.day, race);
      expect(last.where((r) => r.day == addDays(race, -1)), isEmpty);
      expect(p.weekRuns(addDays(runMonday(race), 7), never), isEmpty);
      expect(p.lastWeek(never), runMonday(race));
    });

    test('a late start joins at the matching week, too late is said', () {
      final today = DateTime(2026, 3, 2);
      final late = RunPlan.fitTo(RunGoal.half, today, race: addDays(today, 7 * 7 + 6));
      expect((late.start, late.first), (PlanStart.late, 4));
      final short = RunPlan.fitTo(RunGoal.marathon, today, race: addDays(today, 27));
      expect((short.start, short.first), (PlanStart.tooShort, 12));
      expect(short.better, addDays(today, 27 + 12 * 7));
      final early = RunPlan.fitTo(RunGoal.tenK, today, race: addDays(today, 7 * 14 + 6));
      expect((early.start, early.from), (PlanStart.later, addDays(today, 35)));
    });

    test('a sick day moves its run on, a sick week is repeated without a race', () {
      final monday = DateTime(2026, 3, 2);
      final p = RunPlan(goal: RunGoal.tenK, days: RunPlan.usualDays[3]!, from: monday);
      bool one(DateTime d) => d == addDays(monday, 1);
      final moved = p.weekRuns(monday, one);
      expect([for (final r in moved) (r.day.weekday, r.run.kind)],
          [(3, RunKind.easy), (4, RunKind.easy), (7, RunKind.long)]);
      bool week(DateTime d) => !d.isBefore(monday) && d.isBefore(addDays(monday, 4));
      expect(p.weekOn(addDays(monday, 7), week), 0);
      expect(p.weekOn(addDays(monday, 7), never), 1);
      final race = p.copyWith(race: () => addDays(monday, 69));
      expect(race.weekOn(addDays(monday, 7), week), 1);
      expect(race.weekRuns(addDays(monday, 7), week).any((r) => r.run.kind == RunKind.quality), isFalse);
    });

    test('runs match their plan by day, then missed ones, then early ones', () {
      final monday = DateTime(2026, 3, 2);
      final p = RunPlan(goal: RunGoal.tenK, days: RunPlan.usualDays[3]!, from: monday).weekRuns(monday, never);
      ({DateTime day, int minutes, String run}) did(int d, int min) => (day: addDays(monday, d), minutes: min, run: '$d');
      expect(matchRuns(p, [did(1, 30)]), ['1', null, null]);
      expect(matchRuns(p, [did(2, 30)]), ['2', null, null]);
      expect(matchRuns(p, [did(1, 30), did(3, 30), did(5, 20)]), ['1', '3', null]);
      expect(matchRuns(p, [did(1, 30), did(3, 30), did(5, 60)]), ['1', '3', '5']);
    });

    test('a guided plan survives its own JSON and voices whole minutes', () {
      for (var i = 0; i < 9; i++) {
        final run = RunPlan.ladderRun(i);
        final back = IntervalPlan.fromJson(run.guide!.toJson())!;
        expect((back.steps.length, back.walks, back.rounds), (run.steps.length, true, kRunLadder[i].reps));
        for (final s in run.steps) {
          expect(s.sec < 120 || s.sec % 60 == 0, isTrue);
        }
      }
      expect(IntervalPlan.fromJson({'id': 'plan'}), isNull);
      expect(IntervalPlan.fromJson({'id': 'plan', 'p': [[9, 1, 1, 1], 'x']}), isNull);
      final g = IntervalGuide(RunPlan.ladderRun(0).guide!)..advance(300, 400);
      expect(runStepSpoken(g, t), 'Run. 60 seconds.');
      g.advance(360, 500);
      expect(runStepSpoken(g, t), 'Walk. 90 seconds.');
      expect(runStepSpoken(IntervalGuide(IntervalPlan.presets[1])..advance(600, 900), t), 'Push 1 of 6. 400 metres.');
    });
  });

  group('the plan and the rest of the week', () {
    test('a run day shows on Home and in the calendar', () {
      fit.startRunProgram(daily(RunGoal.first5k));
      expect(fit.runToday!.kind, RunKind.walkRun);
      expect(fit.activeSplit, const SplitDay(sports: ['outdoor-run']));
      expect(fit.trainsOn(todayDate()), isTrue);
      expect(planTitleOn(todayDate()), 'Run and walk, 29\u00a0min');
      expect(fit.splitDates, isEmpty);
      ran(0, km: 3, minutes: 29);
      expect(fit.runToday, isNull);
      fit.endRunProgram();
      expect(planTitleOn(day(1)), '');
    });

    test('lifting splits, routines and picks keep their place', () {
      fit.useSplit('full');
      for (var d = 1; d <= 7; d++) {
        fit.setSplitDay(d, const SplitDay(muscles: ['chest']));
      }
      fit.startRunProgram(daily(RunGoal.first5k));
      expect(fit.todaySplit, const SplitDay(muscles: ['chest'], sports: ['outdoor-run']));
      expect(planTitleOn(todayDate()), 'Chest, Run and walk, 29\u00a0min');
      expect(fit.splitWeek[1], const SplitDay(muscles: ['chest']));
      fit.pickToday(const SplitDay(muscles: ['back']));
      expect((fit.todaySplit!.sports, fit.runToday), (const <String>[], null));
      fit.pickToday(null);
      final id = fit.createRoutine('Leg day');
      fit.toggleRoutineExercise(id, 'qXTaZnJ');
      fit.togglePlanDay(todayDate().weekday, id);
      expect(fit.activeSplit, isNull);
      expect(fit.todayRoutine!.id, id);
      expect(fit.workPlannedOn(todayDate()).sports, ['outdoor-run']);
      expect(planTitleOn(todayDate()), 'Leg day, Run and walk, 29\u00a0min');
      fit.setDayOff(todayDate(), 'sick');
      expect(fit.runToday, isNull);
    });

    test('a week moves on only when the person says so', () {
      fit.startRunProgram(daily(RunGoal.first5k).copyWith(from: day(-6)));
      for (final d in [5, 3, 1]) {
        expect(fit.levelDone, isFalse);
        ran(d);
      }
      expect((fit.levelRuns, fit.levelDone, fit.runProgram!.level), (3, true, 0));
      fit.setRunLevel(1);
      expect((fit.levelRuns, fit.runProgram!.level), (0, 1));
      ran(0);
      fit.setRunLevel(1);
      expect((fit.levelRuns, fit.runProgram!.from), (0, day(1)));
    });

    test('plan, races and shoes survive a backup, and a reset clears them', () {
      final race = day(60);
      fit.startRunProgram(RunPlan(goal: RunGoal.half, days: const [1, 3, 5, 6], from: todayDate(), first: 3, race: race));
      expect(fit.races.single.date, race);
      fit.saveShoe(const Shoe('a', name: 'Blue', uses: {'outdoor-run'}, main: true, remindKm: 600));
      final saved = fit.exportJson();
      fit.resetAllData();
      expect((fit.runProgram, fit.races.length, fit.shoes.length), (null, 0, 0));
      expect(fit.importJson(saved), isTrue);
      final p = fit.runProgram!;
      expect(p.days, [1, 3, 5, 6]);
      expect((p.goal, p.first, p.race), (RunGoal.half, 3, race));
      expect(fit.shoes.single.remindKm, 600);
      expect(fit.races.single.km, closeTo(21.1, 0.01));
      expect(RunPlan.fromJson({'g': 'nope'}), isNull);
      fit.loadRunning({'plan': 5, 'races': [1, {}], 'shoes': 'x'});
      expect((fit.runProgram, fit.races.length, fit.shoes.length), (null, 0, 0));
    });

    test('moving the race moves the plan', () {
      final race = shiftDays(runMonday(todayDate()), 7 * 9 + 5);
      final at = RunPlan.fitTo(RunGoal.tenK, todayDate(), race: race);
      fit.startRunProgram(RunPlan(goal: RunGoal.tenK, days: const [2, 4, 7], from: at.from, first: at.first, race: race));
      final r = fit.races.single;
      fit.saveRace(GoalRace(r.id, name: 'City', date: shiftDays(race, -14), km: 10));
      expect(fit.runProgram!.race, shiftDays(race, -14));
      expect((fit.runProgram!.first, fit.runProgram!.skipped), (0, 2), reason: 'nothing was run yet, so the start stays small');
      expect(fit.runProgramWeeks.last.runs.last.day, shiftDays(race, -14));
    });
  });

  test('a goal race shows in the last eight weeks, steps back after the run and finds its result', () {
    fit.saveRace(GoalRace('r', name: 'City 10K', date: day(60), km: 10));
    expect(fit.raceCard, isNull);
    fit.saveRace(GoalRace('r', name: 'City 10K', date: day(20), km: 10));
    expect(fit.raceCard!.id, 'r');
    fit.saveRace(fit.raceCard!.hide());
    expect(fit.raceCard, isNull);
    fit.saveRace(GoalRace('r', name: 'City 10K', date: todayDate(), km: 10, hidden: true));
    expect(fit.raceCard!.id, 'r');
    ran(0, km: 1.5, minutes: 9);
    final result = ran(0, km: 10, minutes: 55);
    expect(fit.raceCard, isNull);
    expect(fit.raceResult(fit.races.single), result);
    expect((parseGoalTime('1:55'), parseGoalTime('0:52:30'), parseGoalTime('fast'), parseGoalTime('1:75')),
        (6900, 3150, null, null));
  });

  group('jumps and effort', () {
    test('the first run is never warned about, a long planned one is', () {
      final plan = RunPlan(
          goal: RunGoal.half,
          days: [todayDate().weekday % 7 + 1, (todayDate().weekday + 1) % 7 + 1, todayDate().weekday],
          from: todayDate());
      fit.startRunProgram(plan);
      expect(fit.runToday!.kind, RunKind.long);
      expect(fit.runJumpAhead, isNull);
      ran(3, km: 5, minutes: 30);
      expect(fit.runJumpAhead!.cap, closeTo(5.5, 0.001));
      expect(runCapText(), 'Your longest run lately is 5 km. Today, stay under 5.5 km.');
      ran(4, km: 14, minutes: 85);
      expect(fit.runJumpAhead, isNull);
    });

    test('a run far past the usual is noticed once it is done', () {
      ran(5, km: 5);
      ran(1, km: 5.4);
      expect(fit.ranFarLately, isFalse);
      ran(0, km: 9);
      expect(fit.ranFarLately, isTrue);
    });

    test('a rated run uses effort times minutes, an unrated one stays as it was', () {
      final s = ran(0, km: 10, minutes: 60);
      final before = fit.trainingLoad(s);
      fit.feelSession(s, stars: false, value: 3);
      expect(fit.trainingLoad(s), 100);
      fit.feelSession(s, stars: false, value: 1);
      expect(fit.trainingLoad(s), 40);
      fit.feelSession(s, stars: false);
      expect(fit.trainingLoad(s), before);
    });

    test('a rating given after the save is written to disk', () async {
      final s = ran(0);
      fit.feelSession(s, stars: false, value: 4);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.sessions.single.strain, 4);
    });
  });

  group('fastest times', () {
    test('the best stretch is found between samples', () {
      final dist = [for (var i = 0; i <= 200; i++) i * 10.0];
      final sec = <double>[0];
      for (var i = 1; i <= 200; i++) {
        sec.add(sec.last + (i > 63 && i <= 163 ? 2.5 : 4));
      }
      expect(bestOver(dist, sec, 1000), closeTo(250, 0.001));
      expect(bestOver(dist, sec, 1005), closeTo(252, 0.001));
      expect(bestOver(dist, sec, 3000), isNull);
      expect(bestEfforts(dist, sec).keys, [400, 1000, 1500]);
    });

    test('standing still counts, impossible speeds do not', () {
      expect(bestOver([0, 500, 500, 1000], [0, 150, 450, 600], 1000), 600);
      expect(bestEfforts([0, 1000], [0, 100]), isEmpty);
      expect(effortPossible(5000, 733), isTrue);
      expect(effortPossible(5000, 730), isFalse);
    });

    test('older routes give a rough time from what is stored', () {
      final track = RouteTrack([for (var i = 0; i <= 50; i++) RoutePoint(10 + i * 0.001, 20, t: i * 40)]);
      expect(track.efforts, isNull);
      final rough = track.roughEfforts(5600);
      expect(rough[5000]!, closeTo(2000 * 5000 / 5600, 2));
      final old = RouteTrack(const [RoutePoint(1, 2), RoutePoint(1, 2.1)], kmSplits: const [300, 280, 310, 290, 305, 270]);
      expect((old.roughEfforts(6000)[1000], old.roughEfforts(6000)[5000]), (270, 1455));
      final back = RouteTrack.fromJson(RouteTrack(track.points, efforts: const {400: 95.3}).toJson())!;
      expect(back.efforts, {400: 95.3});
    });

    test('a big jump is to check, and can be kept or left out', () {
      ran(20, efforts: const {1000: 330, 5000: 1800});
      final s = ran(2, efforts: const {1000: 290, 5000: 1700});
      expect((fit.runBest(1000)!.check, fit.runBest(5000)!.check), (true, false));
      fit.judgeEffort(s, 1000, keep: true);
      expect(fit.runBest(1000)!.check, isFalse);
      fit.judgeEffort(s, 1000, keep: false);
      expect(fit.runBest(1000)!.sec, 330);
      expect(fit.effortIn(s, 1000), isNull);
      final saved = fit.exportJson();
      fit.importJson(saved);
      expect(fit.runBest(1000)!.sec, 330);
      expect(fit.runBest(5000)!.sec, 1700);
    });
  });

  test('paces and likely times come from the best effort', () {
    final f = RunFitness(5000, 1200);
    expect(f.index, closeTo(49.8, 0.2));
    expect(f.threshold, closeTo(255, 6));
    expect(f.interval, closeTo(235, 6));
    expect(f.easy.slow, greaterThan(f.easy.fast));
    expect(f.predict(3000), isNull);
    final ten = f.predict(10000)!;
    expect(ten.low, closeTo(1200 * math.pow(2, 1.04), 0.01));
    expect(ten.high, greaterThan(ten.low));
    expect(fit.runFitness, isNull);
    ran(100, km: 10, minutes: 40);
    expect(fit.runFitness, isNull);
    ran(10, km: 10, minutes: 60);
    ran(5, km: 5, minutes: 28);
    expect(fit.runFitness!.fitness.meters, 5000);
  });

  test('shoes are put on by themselves and add up from the runs', () {
    fit.saveShoe(const Shoe('a', name: 'Blue', uses: {'outdoor-run'}, main: true, remindKm: 12));
    final one = fit.logActivity('outdoor-run', end: DateTime.now(), sec: 1800, km: 5);
    fit.saveShoe(const Shoe('b', name: 'Red', uses: {'outdoor-run', 'outdoor-walk'}, main: true));
    expect(fit.shoeById('a')!.main, isFalse);
    final two = fit.logActivity('outdoor-run', end: DateTime.now(), sec: 1800, km: 6);
    expect((one.run!.shoe, two.run!.shoe), ('a', 'b'));
    expect(fit.logActivity('outdoor-cycling', end: DateTime.now(), sec: 1800, km: 6).run, isNull);
    fit.setSessionShoe(two, 'a');
    fit.logActivity('outdoor-run', end: DateTime.now(), sec: 1800, km: 2);
    expect((fit.shoeKm('a'), fit.shoeKm('b')), (11, 2));
    fit.setSessionShoe(two, null);
    expect((two.run, fit.shoeKm('a')), (null, 5));
    fit.setSessionShoe(two, 'a');
    fit.logActivity('outdoor-run', end: DateTime.now(), sec: 1800, km: 3);
    expect(fit.shoeWorn(fit.shoeById('a')!), isFalse);
    final last = fit.sessions.last;
    fit.setSessionShoe(last, 'a');
    expect(fit.shoeWorn(fit.shoeById('a')!), isTrue);
    fit.deleteShoe(fit.shoeById('a')!);
    expect((fit.shoeById('a')!.retired, fit.shoeKm('a')), (true, 14));
  });

  group('guided results', () {
    late Directory dir;
    late FakeSource source;
    late DateTime now;
    var at = 0.0;
    RunTracker make() => RunTracker(source: source, journal: FileRunJournal(dir: () async => dir), now: () => now);
    void go(int sec, double speed) {
      for (var i = 0; i < sec; i++) {
        now = now.add(const Duration(seconds: 1));
        at += speed;
        source.fixes.add(RunFix(10 + at / 111195, 20, now, accuracy: 5, altitude: 10));
      }
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('laps');
      source = FakeSource();
      now = DateTime(2026, 5, 4, 7);
      at = 0;
    });
    tearDown(() => dir.delete(recursive: true));

    const plan = IntervalPlan(id: 'walkrun', warmSec: 60, reps: 2, workSec: 100, restSec: 60, coolSec: 60);

    test('each step keeps its time and distance', () async {
      final run = make();
      await run.start(RunActivity.run, title: '', text: '', plan: plan);
      go(60, 3);
      go(100, 5);
      go(60, 3);
      go(100, 4);
      go(30, 3);
      final s = fit.saveRun(run.result()!);
      final laps = s.run!.laps;
      expect([for (final l in laps) (l.kind, l.sec.round())], [
        (RunStepKind.warmup, 60),
        (RunStepKind.work, 100),
        (RunStepKind.rest, 60),
        (RunStepKind.work, 100),
        (RunStepKind.cooldown, 30),
      ]);
      expect(laps[1].meters, closeTo(500, 12));
      expect(laps[3].meters, closeTo(400, 12));
      expect(s.run!.workAverage!.meters, closeTo(450, 12));
      expect(s.route!.efforts!.keys, containsAll([400, 1000]));
      expect(s.route!.efforts![400], closeTo(80, 4));
      final back = LoggedSession.fromJson(s.toJson());
      expect(back.run!.laps, hasLength(5));
      expect(back.route!.efforts, s.route!.efforts);
      await run.discard();
    });

    test('results survive the app being killed', () async {
      final run = make();
      await run.start(RunActivity.run, title: '', text: '', plan: RunPlan.ladderRun(0).guide);
      go(300, 2);
      go(60, 3);
      go(20, 2);
      final journal = FileRunJournal(dir: () async => dir);
      while (((await journal.read())?.samples.length ?? 0) < run.samples.length) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final again = make();
      await again.recover();
      expect((again.guide!.index, again.guide!.walks, again.guide!.reps), (2, true, 8));
      final laps = again.result()!.laps;
      expect([for (final l in laps.take(2)) l.sec.round()], [300, 60]);
      expect(laps[1].meters, closeTo(180, 10));
      await again.discard();
    });

    test('a journal and a run saved by an older version still load', () {
      final old = FileRunJournal.parse([
        '["a","run",1000,{"id":"speed","w":600,"n":6,"m":400,"r":90,"c":600}]',
        '["s",10.0,20.0,2000,null,0]',
        '["i",2,700.0,1500.0]',
      ])!;
      expect((old.plan!.id, old.stepIndex, old.stepMeters), ('speed', 2, 1500));
      final g = IntervalGuide(old.plan!)..restore(old.stepIndex, old.stepSec, old.stepMeters, old.stepEnds);
      expect(g.laps(sec: 800, meters: 1600).single.kind, RunStepKind.rest);
      final s = LoggedSession.fromJson({
        'd': '2026-01-02T08:00:00.000',
        'dur': 1800,
        'ex': [{'id': 'outdoor-run', 'n': 'Run', 'p': 'quads', 's': []}],
      });
      expect(s.run, isNull);
      expect(RunDetails.fromJson({'l': [[1, 1, 60, 200], 'x', [99, 0, 0, 0]]})!.laps, hasLength(1));
    });
  });

  for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(360, 780), 1.3), (const Size(393, 852), 1.0)]) {
    testWidgets('running pages fit ${size.width} at $scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      Future<void> settle([String? seen]) async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
        if (seen != null) expect(find.textContaining(seen), findsWidgets);
      }

      Future<void> press(String text) async {
        final f = find.textContaining(text).last;
        await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(f, warnIfMissed: false);
        await settle();
      }

      RunTracker.instance = RunTracker(source: FakeSource());
      await tester.pumpWidget(const GymManeApp());
      fit.goRunPlan();
      await settle('What are you training for?');
      await press('Marathon');
      await settle('Have you run 12 km');
      await press('Not yet');
      await press('Choose: Half marathon');
      await settle('Are you 18 or older?');
      await press('Yes');
      await press('Yes');
      await settle('First week: 3 runs');
      await Scrollable.ensureVisible(tester.element(find.text('5').last), alignment: 0.5);
      await tester.tap(find.text('5').last);
      await settle('Slow recovery run');
      await press('Start this programme');
      await settle('Half marathon');
      expect(fit.runProgram!.days, hasLength(5));
      await tester.tap(find.bySemanticsLabel(t.rcMenu));
      await settle();
      await press('Change days');
      await settle(t.rcWhichDay);
      Navigator.of(tester.element(find.text(t.rcWhichDay))).pop();
      await settle();

      fit.startRunProgram(daily(RunGoal.first5k));
      await settle('Run and walk, 29\u00a0min');
      fit.saveRace(GoalRace('r', name: 'The Great City Half Marathon', date: day(12), km: 21.1, goalSec: 7200));
      fit.nudgeAsked = true;
      fit.goHome();
      await settle('29\u00a0min');
      if (size.width >= 360) expect(find.textContaining('8 x 1:00 running'), findsWidgets);
      expect(find.text('The Great City Half Marathon'), findsOneWidget);
      fit.goRun();
      await settle('Run and walk, 29\u00a0min');
      await press('Guided intervals');
      await settle('Free run');
      Navigator.of(tester.element(find.text('Free run, no intervals'))).pop();
      await settle();

      ran(20, efforts: const {400: 110, 1000: 330, 5000: 1800});
      final s = ran(0, km: 5.2, efforts: const {400: 90, 1000: 320, 5000: 1750});
      s.run = RunDetails(walks: true, laps: [
        for (final (i, st) in RunPlan.ladderRun(0).steps.indexed) RunLap(st.kind, st.rep, st.sec.toDouble(), 100.0 + i * 7),
      ]);
      fit.saveShoe(const Shoe('a', name: 'Blue trainers with a long name', uses: {'outdoor-run'}, main: true, remindKm: 1));
      fit.setSessionShoe(s, 'a');
      fit.openWorkout(s);
      await settle('How hard was it?');
      expect(find.byType(RunLapsCard), findsOneWidget);
      expect(find.text('To check'), findsOneWidget);
      await press('Leave it out');
      expect(fit.effortLeftOut(s, 400), isTrue);
      fit.goRoutes();
      await settle('FASTEST TIMES');
      fit.goForm();
      await settle('Your training paces');
      unawaited(showShoesSheet(tester.element(find.byType(Scaffold).first)));
      await settle('Add a pair');
      await press('Blue trainers');
      await settle('Retire this pair');
      Navigator.of(tester.element(find.byType(Scaffold).first)).popUntil((r) => r.isFirst);
      await settle();
      unawaited(showRaceSheet(tester.element(find.byType(Scaffold).first), race: fit.races.first));
      await settle('Goal time');
      Navigator.of(tester.element(find.byType(Scaffold).first)).popUntil((r) => r.isFirst);
      await settle();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
