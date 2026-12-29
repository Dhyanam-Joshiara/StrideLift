import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/beat_last.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/goal_date.dart';
import 'package:gymmane/models/nutrition.dart' show Tracker;
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/run_rival.dart';
import 'package:gymmane/models/wellness.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/beat_line.dart';
import 'package:gymmane/widgets/goal_cards.dart';
import 'package:gymmane/widgets/rival_bar.dart';
import 'package:gymmane/widgets/ui_kit.dart' show PrimaryButton;
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';
final today = DateTime(2026, 6, 15);

DateTime ago(int days) => DateTime(today.year, today.month, today.day - days);

GoalDate lift(List<DayValue> days, double target) => goalDateFor(days: days, target: target, today: today, rules: GoalRules.lift);

List<DayValue> person(double Function(double week) kg, {int weeks = 12, List<int> on = const [6, 3], double noise = 0.01, int seed = 3}) {
  final r = math.Random(seed);
  return [
    for (var w = weeks - 1; w >= 0; w--)
      for (final d in on) (day: ago(w * 7 + d), value: kg(weeks - w - d / 7) * (1 + (r.nextDouble() * 2 - 1) * noise)),
  ];
}

class GpsStub implements RunSource {
  final fixes = StreamController<RunFix>.broadcast(sync: true);

  @override
  Future<RunPermission> ensurePermission() async => RunPermission.granted;

  @override
  Stream<RunFix> watch({required String title, required String text}) => fixes.stream;
}

class NoJournal implements RunJournal {
  @override
  dynamic noSuchMethod(Invocation i) => i.memberName == #read ? Future<Never>.error('none') : Future<void>.value();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    for (final f in jsonDecode(await rootBundle.loadString('FontManifest.json')) as List) {
      final font = FontLoader(f['family'] as String);
      for (final a in f['fonts'] as List) {
        font.addFont(rootBundle.load(a['asset'] as String));
      }
      await font.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.warmUpOn = false;
    fit
      ..onboarded = true
      ..gamification = false
      ..startCountdown = false
      ..units = 'kg'
      ..setLanguage('en');
  });

  LoggedSession day(int back, List<LoggedSet> sets, {String id = bench, bool deload = false}) {
    final s = LoggedSession(DateTime.now().subtract(Duration(days: back, minutes: 5)), 1800,
        [LoggedExercise(id, id, fit.exerciseById(id)!.primary, sets)],
        deload: deload);
    fit.sessions
      ..add(s)
      ..sort((a, b) => a.date.compareTo(b.date));
    return s;
  }

  group('goal date', () {
    test('beginner, steady lifter: a range that holds the true week', () {
      double fresh(double w) => 30 * (1 + 0.16 * math.log(1 + w / 8));
      final a = lift(person(fresh, weeks: 6), fresh(6) * 1.06);
      expect(a.answer, GoalAnswer.range);
      final truth = List.generate(100, (i) => i / 2).firstWhere((w) => fresh(6 + w) >= fresh(6) * 1.06);
      expect(a.low, lessThanOrEqualTo(truth));
      expect(a.high, greaterThanOrEqualTo(truth));

      double steady(double w) => 80 + w * 0.8;
      final b = lift(person(steady), 96);
      expect(b.answer, GoalAnswer.range);
      expect(b.low, lessThanOrEqualTo(9));
      expect(b.high, greaterThanOrEqualTo(8));
    });

    test('less data gives a wider range', () {
      double steady(double w) => 60 + w;
      final few = lift(person(steady, weeks: 4, on: [3], noise: 0), steady(4) + 4);
      final many = lift(person(steady, weeks: 14, noise: 0), steady(14) + 4);
      expect(few.high - few.low, greaterThan(many.high - many.low));
    });

    test('two points are never a trend, and it says how many days are missing', () {
      final a = lift([(day: ago(8), value: 50), (day: ago(1), value: 60)], 62);
      expect((a.answer, a.missing), (GoalAnswer.tooFew, 2));
      expect(lift(const [], 60).missing, 4);
    });

    test('a plateau says it is not getting closer', () {
      expect(lift(person((w) => 80, noise: 0.012), 86).answer, GoalAnswer.away);
      expect(lift(person((w) => 70 + math.min(w, 8) * 1.2, weeks: 15), 86).answer, GoalAnswer.away);
      expect(lift(person((w) => 80 - w * 0.4), 86).answer, GoalAnswer.away);
    });

    test('after a break of 3 weeks only the days since count', () {
      final before = person((w) => 70 + w).map((d) => (day: d.day.subtract(const Duration(days: 30)), value: d.value)).toList();
      expect(lift(before, 90).answer, GoalAnswer.stale);
      final back = [...before, (day: ago(4), value: 74.0), (day: ago(1), value: 75.0)];
      final a = lift(back, 90);
      expect((a.answer, a.missing, a.afterBreak), (GoalAnswer.tooFew, 2, true));
    });

    test('light days and a typing mistake do not move the answer', () {
      final clean = person((w) => 60 + w * 0.8, noise: 0);
      final odd = [
        for (final (i, d) in clean.indexed) (day: d.day, value: i == 9 ? 600.0 : i == 14 || i == 18 ? d.value * 0.8 : d.value),
      ];
      final a = lift(clean, 76), b = lift(odd, 76);
      expect(b.answer, a.answer);
      expect((b.low - a.low).abs() + (b.high - a.high).abs(), lessThanOrEqualTo(2));
    });

    test('nothing beyond half a year gets a date', () {
      expect(lift(person((w) => 100 + w * 0.3, noise: 0), 130).answer, GoalAnswer.later);
    });

    test('runner: the time goes down toward 30 minutes', () {
      final a = goalDateFor(
          days: person((w) => 2100 - w * 15, noise: 0.005), target: 1800, today: today, rules: GoalRules.runTime);
      expect(a.answer, GoalAnswer.range);
      expect(a.low, lessThanOrEqualTo(10));
      expect(a.high, greaterThanOrEqualTo(8));
    });

    test('body weight faster than the safe speed gets no date', () {
      const rules = GoalRules(up: false, fastest: 0.0075, oddShare: 0.04, middle: true, warnsFast: true);
      GoalDate at(double weekly) => goalDateFor(
          days: person((w) => 80 - w * weekly, weeks: 6, noise: 0.002), target: 70, today: today, rules: rules);
      expect(at(1.4).answer, GoalAnswer.tooFast);
      expect(at(0.4).answer, isIn([GoalAnswer.range, GoalAnswer.open]));
    });
  });

  group('goals in the app', () {
    void train({int weeks = 8, double step = 1.25}) {
      for (var w = weeks - 1; w >= 0; w--) {
        for (final d in [5, 2]) {
          final kg = 40 + (weeks - 1 - w) * step;
          day(w * 7 + d, [LoggedSet(8, kg), LoggedSet(8, kg), LoggedSet(7, kg)]);
        }
      }
    }

    test('one offer after enough data, one tap sets it, and no is respected', () {
      day(2, [LoggedSet(8, 40)]);
      expect(fit.goalOffer, isNull);
      fit.sessions.clear();
      train();
      final offer = fit.goalOffer!;
      expect((offer.id, offer.reps), (bench, 8));
      expect(offer.target, inInclusiveRange(50, 55));
      expect(offer.answer!.answer, GoalAnswer.range);
      fit.hideGoalOffer();
      expect(fit.goalOffer, isNull);
      fit.loadGoals(null);
      saveGoal(offer);
      expect(fit.goalOffer, isNull);
      expect(fit.goalViews.single.id, bench);
    });

    test('reached only by a set after the goal was made, then the next one is above it', () {
      train();
      fit.setExerciseGoal(bench, 50, null, reps: 8);
      expect(fit.goalViews.single.reached, isNull);
      final s = day(0, [LoggedSet(6, 50), LoggedSet(8, 50)]);
      fit.persistNow();
      expect(fit.goalViews.single.reached, s.date);
      expect(fit.goalsReachedIn(s).single.id, bench);
      expect(fit.liftSpot(bench)!.target, greaterThan(50));
    });

    test('old goals, new goals and the switches survive a save, reset clears them', () {
      fit.setExerciseGoal(bench, 60, null, reps: 5);
      fit.setRunAim(const RunAim(5, sec: 1800));
      fit.toggleBeatRun();
      fit.pickRival('best');
      final raw = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      (raw['goals'] as Map)['old'] = {'t': 80};
      fit.resetAllData();
      fit.warmUpOn = false;
      expect((fit.exerciseGoals.isEmpty, fit.runAim, fit.beatRun, fit.rivalPick), (true, null, true, 'last'));
      fit.applyBackup(raw);
      expect((fit.exerciseGoals[bench]!.target, fit.exerciseGoals[bench]!.reps), (60, 5));
      expect((fit.exerciseGoals['old']!.reps, fit.exerciseGoals['old']!.at), (1, null));
      expect((fit.runAim!.sec, fit.beatRun, fit.beatLift, fit.rivalPick), (1800, false, true, 'best'));
      fit.loadGoals({'run': 'x', 'rival': 3, 'offerOff': []});
      expect(fit.runAim, isNull);
    });

    test('a painful lift gets no date and no offer', () {
      train();
      day(1, [LoggedSet(8, 47.5, note: 'shoulder pain')]);
      expect(fit.goalOffer, isNull);
      fit.setExerciseGoal(bench, 60, null);
      expect(goalSentence(fit.goalViews.single), t.gdRest);
    });

    test('5 km under 30 minutes from logged runs', () {
      for (var w = 7; w >= 0; w--) {
        fit.logActivity('outdoor-run', end: DateTime.now().subtract(Duration(days: w * 7 + 2)), sec: 2000 - (7 - w) * 18, km: 5.2);
      }
      fit.setRunAim(RunAim(5, sec: 1740, at: todayDate()));
      final g = fit.runView()!;
      expect(g.answer!.answer, GoalAnswer.range);
      expect(g.guessed, isFalse);
      fit.logActivity('outdoor-run', end: DateTime.now(), sec: 1770, km: 5.1);
      expect(fit.runView()!.reached, isNotNull);
    });

    group('body weight', () {
      setUp(() {
        fit
          ..bodyKnown = true
          ..profile.age = 30
          ..profile.heightCm = 175;
        for (var d = 40; d >= 0; d -= 3) {
          fit.bodyweight.add(BodyweightEntry(DateTime.now().subtract(Duration(days: d)), 74 + d * 0.05));
        }
        fit.setWeightGoal(72);
      });

      test('shows a range, and never below the lowest weight My plan uses', () {
        expect(fit.weightView()!.answer!.dated, isTrue);
        expect(fit.weightAimSafe(50), isFalse);
        fit.setWeightGoal(50);
        expect(fit.weightGoalKg, 72);
        fit.weightGoalKg = 50;
        expect(goalSentence(fit.weightView()!), t.gdRefused);
      });

      test('nothing under 18, in pregnancy, after an eating disorder answer or with hidden numbers', () {
        fit.profile.age = 17;
        expect(fit.weightView(), isNull);
        fit.profile.age = 30;
        fit.setPlanSafety(const PlanSafety({HealthFact.pregnant}));
        expect(fit.weightView(), isNull);
        fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
        expect(fit.goalViews, isEmpty);
        fit.setPlanSafety(const PlanSafety({}));
        expect(fit.weightView(), isNotNull);
        fit.hiddenByPlan.add(Tracker.weight);
        fit.trackers.remove(Tracker.weight);
        expect(fit.weightView(), isNull);
      });
    });
  });

  group('beat your last time', () {
    BeatSet s(int reps, double kg, {int sec = 0, int sign = 0}) => (reps: reps, kg: kg, sec: sec, sign: sign);

    test('reps, seconds and different weights', () {
      final a = beatLast([s(10, 50), s(10, 50)], [s(9, 50), s(9, 50), s(9, 50)])!;
      expect((a.unit, a.by, a.sets), (BeatUnit.reps, 2, 2));
      final b = beatLast([s(0, 0, sec: 50)], [s(0, 0, sec: 60)])!;
      expect((b.unit, b.by), (BeatUnit.seconds, -10));
      final c = beatLast([s(5, 15, sign: 0)], [s(12, 12.5)])!;
      expect((c.unit, c.by, c.kg), (BeatUnit.weight, 0, 2.5));
      expect(beatLast(const [], [s(1, 1)]), isNull);
      expect(beatLast([s(1, 1)], [s(0, 1, sec: 30)]), isNull);
    });

    void start({String id = bench}) {
      fit.sessionPicks.add(id);
      fit.startSession();
    }

    void done(int i, int reps, double kg) {
      fit.session!.exercises.first.sets[i]
        ..reps = reps
        ..weight = kg
        ..done = true;
    }

    test('a workout over midnight is named by the day it began', () {
      final now = DateTime.now();
      final end = DateTime(now.year, now.month, now.day - 3, 0, 20);
      fit.sessions.add(LoggedSession(end, 1800, [
        LoggedExercise(bench, bench, fit.exerciseById(bench)!.primary, [LoggedSet(10, 40)]),
      ]));
      start();
      done(0, 12, 40);
      final began = DateTime(now.year, now.month, now.day - 4);
      expect(beatText(bench, fit.beatFor(0)!.stand!, fit.beatFor(0)!.day), '2 reps ahead of ${t.weekdayInline(began.weekday)}');
    });

    test('live standing against the same sets, in words', () {
      final last = day(2, [LoggedSet(10, 40), LoggedSet(9, 40), LoggedSet(8, 40)]);
      start();
      final name = t.weekdayInline(last.dayKey.weekday);
      String line() => beatText(bench, fit.beatFor(0)!.stand!, fit.beatFor(0)!.day);
      expect(fit.beatFor(0)!.stand, isNull);
      expect(fit.beatFor(0)!.next!.set.reps, 10);
      done(0, 12, 40);
      expect(line(), '2 reps ahead of $name');
      done(1, 7, 40);
      expect(line(), 'Level with $name');
      done(2, 7, 40);
      expect(line(), '$name had 1 rep more');
      fit.finishSession();
      expect(fit.summaryBeat!.reps, -1);
    });

    test('the lighter part of a set does not count against you, in pounds the numbers fit', () {
      day(2, [LoggedSet(10, 40, parts: const [(reps: 6, weight: 30)])]);
      start();
      done(0, 10, 40);
      expect(fit.beatFor(0)!.stand!.by, 0);
      fit.units = 'lb';
      done(0, 10, fit.fromDisplayWeight(95));
      expect(beatText(bench, fit.beatFor(0)!.stand!, DateTime.now()), contains('lb heavier'));
    });

    test('silent on light, painful and tired days, and when switched off', () {
      final last = day(2, [LoggedSet(10, 40), LoggedSet(10, 40)]);
      start();
      done(0, 8, 40);
      expect(fit.beatFor(0), isNotNull);
      fit.session!.deload = true;
      expect(fit.beatFor(0), isNull);
      fit.session!.deload = false;
      fit.setSessionEnergy(1);
      expect(fit.beatFor(0), isNull);
      expect(fit.fairRaceDelta, isNull);
      fit.setSessionEnergy(4);
      expect(fit.beatFor(0), isNotNull);
      fit.toggleBeatLift();
      expect(fit.beatFor(0), isNull);
      fit.toggleBeatLift();
      last.exercises.first.sets[0] = LoggedSet(10, 40, note: 'elbow hurts');
      fit.persistNow();
      expect(fit.beatFor(0), isNull);
    });

    test('a planned heavier first set is not called behind', () {
      day(2, [LoggedSet(12, 50), LoggedSet(12, 50), LoggedSet(12, 50)]);
      start();
      final hint = fit.hintFor(0)!;
      done(0, hint.sets.first.reps, hint.sets.first.kg);
      expect(fit.beatFor(0)!.stand!.sign, greaterThanOrEqualTo(0));
      final delta = fit.fairRaceDelta;
      expect(delta == null || delta >= 0, isTrue);
    });
  });

  group('run along', () {
    const metre = 1 / 111195.0;

    LoggedSession ran(int back, double km, int sec, {RouteTrack? track, String id = 'outdoor-run'}) {
      final s = fit.logActivity(id, end: DateTime.now().subtract(Duration(days: back)), sec: sec, km: km);
      s.route = track;
      return s;
    }

    test('nobody on a first run, then last and best of the same length', () {
      expect(fit.rivalsFor('outdoor-run'), isNull);
      ran(40, 5.1, 1500);
      ran(30, 10, 3000);
      ran(6, 5, 1800);
      expect(fit.rivalFor('outdoor-run')!.sec, 1800);
      expect(fit.rivalsFor('outdoor-run')!.best!.sec, 1500);
      fit.pickRival('best');
      expect(fit.rivalFor('outdoor-run')!.best, isTrue);
      fit.pickRival('off');
      expect(fit.rivalFor('outdoor-run'), isNull);
      fit.pickRival('last');
      fit.toggleBeatRun();
      expect(fit.rivalsFor('outdoor-run'), isNull);
    });

    test('nobody on a sick or tired day', () {
      ran(6, 5, 1800);
      fit.setDayOff(todayDate(), 'sick');
      expect(fit.rivalsFor('outdoor-run'), isNull);
      fit.setDayOff(todayDate(), null);
      expect(fit.rivalsFor('outdoor-run'), isNotNull);
      fit.moods.add(MoodEntry(id: 'm', date: DateTime.now(), value: 1));
      fit.persistNow();
      expect(fit.rivalsFor('outdoor-run'), isNull);
    });

    test('standing time of the old run is left out', () {
      final track = RouteTrack([
        const RoutePoint(10, 20, t: 0),
        const RoutePoint(10 + 500 * metre, 20, t: 200),
        const RoutePoint(10 + 501 * metre, 20, t: 320),
        const RoutePoint(10 + 1500 * metre, 20, t: 720),
      ]);
      final r = RunRival.of(today, 1500, 600, track);
      expect(r.metersAt(200), closeTo(500, 5));
      expect(r.metersAt(210), closeTo(525, 8));
      expect(r.metersAt(9999), 1500);
      expect(RunRival.of(today, 1500, 600, null).metersAt(300), 750);
    });

    test('ahead, lost signal, and the finish line', () {
      final race = RivalRace(RunRival(date: today, meters: 1000, sec: 400));
      expect(race.update(104, 40).meters, 0);
      expect(race.update(290, 100).meters, 40);
      expect(race.update(290, 160, lost: true).meters, 40);
      expect(race.update(420, 180).meters, -30);
      expect(race.update(1000, 380).finishedBy, 20);
      expect(race.update(1400, 700).finishedBy, 20);
    });

    test('auto-pause: standing at a light costs nothing', () async {
      var now = DateTime(2026, 5, 4, 7);
      final gps = GpsStub();
      final run = RunTracker(source: gps, journal: NoJournal(), now: () => now, autoPauses: (_) => true, notice: (_, _) {});
      await run.start(RunActivity.run, title: 'Run', text: 'x');
      run.race = RivalRace(RunRival(date: today, meters: 3000, sec: 1200));
      var at = 0.0;
      void go(int sec, double speed) {
        for (var i = 0; i < sec; i++) {
          now = now.add(const Duration(seconds: 1));
          at += speed;
          gps.fixes.add(RunFix(10 + at * metre, 20, now, accuracy: 5, speed: speed));
          run.tick();
        }
      }

      go(300, 3);
      final before = run.rivalStand!.meters;
      expect(before, closeTo(150, 20));
      go(90, 0);
      expect(run.autoPaused, isTrue);
      expect(run.rivalStand!.meters, closeTo(before, 20));
      expect(run.rivalWaits, isFalse);
      go(60, 3);
      expect(run.rivalStand!.meters, closeTo(180, 30));
      now = now.add(const Duration(seconds: 15));
      expect(run.rivalWaits, isTrue);
      await run.discard();
      expect(run.race, isNull);
    });

    test('words on the page and for the voice', () {
      final r = RunRival(date: shiftDays(todayDate(), -30), meters: 5000, sec: 1800);
      expect(rivalText(r, const RivalStand(meters: 40, mine: 0, theirs: 0), miles: false), '40 m ahead of your last run');
      expect(rivalText(r, const RivalStand(meters: -40, mine: 0, theirs: 0), miles: false), 'Your last run is 40 m ahead');
      expect(rivalText(r, const RivalStand(meters: 0, mine: 0, theirs: 0, finishedBy: 40), miles: false),
          '5 km done, 0:40 faster than your last run');
      expect(rivalSaid(r, const RivalStand(meters: -90, mine: 0, theirs: 0), t, miles: true), 'Your last run is 100 yards ahead.');
    });
  });

  for (final (size, scale) in const [(Size(320, 640), 1.6), (Size(320, 640), 1.3), (Size(360, 780), 1.3)]) {
    testWidgets('the screens fit at ${size.width.round()}x${size.height.round()} with text $scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      for (var w = 7; w >= 0; w--) {
        day(w * 7 + 2, [LoggedSet(8, 40 + (7 - w) * 1.25), LoggedSet(8, 40 + (7 - w) * 1.25)]);
      }
      fit.logActivity('outdoor-run', end: DateTime.now().subtract(const Duration(days: 9)), sec: 1800, km: 5);
      await tester.pumpWidget(const GymManeApp());
      Future<void> look() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
      }

      BuildContext page() => tester.element(find.byType(Scaffold).first);
      Future<void> close() async {
        Navigator.of(page()).popUntil((r) => r.isFirst);
        await look();
      }

      fit.goProgress();
      await look();
      Future<void> down(Finder what) async {
        await tester.scrollUntilVisible(what, 150, scrollable: find.byWidgetPredicate((w) => w is Scrollable && w.axis == Axis.vertical).first);
        await look();
      }

      await down(find.text(t.gdOffer));
      expect(find.text(t.gdOffer), findsOneWidget);
      unawaited(showGoalSheet(page(), AimKind.lift, id: bench));
      await look();
      await tester.ensureVisible(find.text(t.gdMaxShort));
      await tester.tap(find.text(t.gdMaxShort));
      await look();
      await tester.ensureVisible(find.byType(PrimaryButton).last);
      await look();
      await tester.tap(find.byType(PrimaryButton).last);
      await look();
      expect(fit.exerciseGoals[bench]!.reps, 0);
      expect(find.byType(GoalCard), findsOneWidget);
      unawaited(showGoalSheet(page(), AimKind.run));
      await look();
      await close();
      unawaited(showGoalsSheet(page()));
      await look();
      await close();
      fit.goRun();
      await look();
      await tester.ensureVisible(find.text(t.rivalTitle));
      await look();
      fit.goHome();
      fit.sessionPicks.add(bench);
      fit.startSession();
      await look();
      fit.session!.exercises.first.sets.first
        ..reps = 10
        ..done = true;
      fit.persistNow();
      fit.setSessionEnergy(4);
      await look();
      final stand = find.text(beatText(bench, fit.beatFor(0)!.stand!, fit.beatFor(0)!.day));
      expect(stand, findsOneWidget);
      expect(tester.getTopLeft(stand).dy, lessThan(size.height));
      fit.finishSession();
      await look();
      expect(find.byType(BeatTotalCard), findsOneWidget);
      fit.saveAndExit();
      await look();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
