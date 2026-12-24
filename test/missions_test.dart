import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/challenge.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/levels.dart';
import 'package:gymmane/models/missions.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/services/train_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/level_line.dart';
import 'package:gymmane/widgets/mission_card.dart';
import 'package:gymmane/widgets/mission_text.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const bench = 'EIeI8Vf';
const curl = '25GPyDY';
final monday = DateTime(2026, 6, 15);

DateTime week(int n) => DateTime(monday.year, monday.month, monday.day + 7 * n);

const lifter = MissionFacts(
  trainLeft: 3,
  weeksKnown: 4,
  lifts: true,
  liftSessions: 20,
  activePerWeek: 3,
  gapDays: 1,
  parts: [(part: MusclePart.chestUpper, days: 20), (part: MusclePart.calf, days: null)],
  newExercise: true,
  repeats: true,
  asksSore: true,
);

MissionFacts anyone(math.Random r) {
  int n(int max) => r.nextInt(max + 1);
  final left = 1 + r.nextInt(7);
  final lifts = r.nextBool();
  final runs = r.nextInt(4) == 0 ? 0 : n(5);
  final care = MissionCare.values[r.nextInt(4)];
  return MissionFacts(
    daysLeft: left,
    trainLeft: care == MissionCare.off ? 0 : lifts || runs > 0 ? 1 + r.nextInt(math.max(1, left - 1)) : 0,
    weeksKnown: 1 + r.nextInt(4),
    care: care,
    easing: r.nextInt(4) == 0,
    lifts: lifts,
    liftSessions: lifts ? 1 + r.nextInt(50) : 0,
    activePerWeek: r.nextInt(8).toDouble(),
    gapDays: r.nextInt(5) == 0 ? 14 + r.nextInt(30) : r.nextInt(7),
    parts: [
      if (lifts)
        for (final p in MusclePart.values)
          if (p.needed && r.nextInt(5) == 0) (part: p, days: r.nextBool() ? null : 14 + r.nextInt(30)),
    ],
    runsLast: runs,
    runRoomKm: r.nextDouble() * 5 - 1,
    runsPlanned: r.nextInt(4) == 0 ? n(4) : null,
    newExercise: lifts,
    repeats: lifts && r.nextBool(),
    walks: n(10),
    mobility: n(10),
    nights: n(28),
    goodNights: n(20),
    moods: n(28),
    notes: n(5),
    asksSore: lifts,
    foodDays: n(28),
    breakfastOk: r.nextBool(),
    breakfasts: n(28),
    fullDays: n(28),
    proteinOk: r.nextBool(),
    proteinDays: n(28),
    proteinShare: r.nextDouble(),
    waterOk: r.nextBool(),
    waterDays: n(28),
    waterGoalDays: n(28),
  );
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

  group('choosing three', () {
    test('the same data and week give the same three', () {
      final a = pickMissions(lifter, week: monday), b = pickMissions(lifter, week: monday);
      expect([for (final m in a) m.signature], [for (final m in b) m.signature]);
      expect(a.length, 3);
    });

    test('one easy, one normal, one that stretches', () {
      expect([for (final m in pickMissions(lifter, week: monday)) m.tier], MissionTier.values);
    });

    test('a missing part is chosen first', () {
      expect(pickMissions(lifter, week: monday).any((m) => m.kind == MissionKind.part), isTrue);
    });

    test('for 2,000 made-up people every mission is allowed, reachable and different', () {
      final r = math.Random(4);
      for (var i = 0; i < 2000; i++) {
        final f = anyone(r);
        final items = pickMissions(f, week: week(r.nextInt(60)));
        final kinds = {for (final m in items) m.kind};
        expect(kinds.length, items.length);
        if (f.daysLeft >= 3) expect(items.length, 3, reason: '$i');
        for (final m in items) {
          expect(missionReachable(m, f), isTrue, reason: m.signature);
          expect(missionAllowed(m.kind, f, target: m.target, tier: m.tier), isTrue);
          if (!const {MissionKind.part, MissionKind.fresh}.contains(m.kind)) expect(m.target, lessThanOrEqualTo(f.daysLeft));
          if (f.care == MissionCare.off) expect(m.kind.moves, isFalse);
          if (f.care == MissionCare.tired && m.kind.moves) expect((m.kind, m.target), (MissionKind.mobility, 1));
          if (f.easing && m.kind.moves) expect(m.tier, isNot(MissionTier.stretch));
          if (m.kind == MissionKind.run && f.runsPlanned == null && m.target > f.runsLast) {
            expect(m.target, f.runsLast + 1);
            expect(f.runRoomKm, greaterThanOrEqualTo(1.5));
          }
        }
        expect(kinds.containsAll({MissionKind.sleep, MissionKind.sleepLog}), isFalse);
      }
    });

    test('the same three never come back within half a year, done or not', () {
      for (final done in [true, false]) {
        for (final f in [lifter, const MissionFacts(care: MissionCare.off), const MissionFacts(foodDays: 20, weeksKnown: 4, breakfastOk: true)]) {
          final past = <MissionWeek>[];
          for (var i = 0; i < kMissionWeeksKept; i++) {
            final items = pickMissions(f, week: week(i), before: past);
            final now = MissionWeek(week(i), week(i + 1), [for (final m in items) done ? m.tick(week(i)) : m]);
            if (f.care != MissionCare.off) expect(past.map((w) => w.signature), isNot(contains(now.signature)));
            past.add(now);
          }
        }
      }
    });

    test('a part that was missed is not asked for again for four weeks', () {
      final past = <MissionWeek>[];
      final seen = <MusclePart, int>{};
      for (var i = 0; i < 20; i++) {
        final items = pickMissions(lifter, week: week(i), before: past);
        for (final m in items) {
          if (m.part == null) continue;
          expect(i - (seen[m.part!] ?? -9), greaterThan(kPartQuietWeeks));
          seen[m.part!] = i;
        }
        past.add(MissionWeek(week(i), week(i + 1), items));
      }
      expect(seen.length, 2);
    });

    test('a kind that is already a challenge is left out', () {
      final f = MissionFacts(trainLeft: 3, lifts: true, liftSessions: 9, newExercise: true, blocked: {MissionKind.fresh, MissionKind.mood});
      for (var i = 0; i < 20; i++) {
        expect(pickMissions(f, week: week(i)).any((m) => f.blocked.contains(m.kind)), isFalse);
      }
    });

    test('swapping gives another kind that was not shown', () {
      final now = MissionWeek(monday, week(1), pickMissions(lifter, week: monday));
      for (var slot = 0; slot < 3; slot++) {
        final next = swapMission(lifter, now, slot)!;
        expect(now.shown, isNot(contains(next.kind)));
      }
    });

    test('after a long break the first thing is one workout, without parts or records', () {
      const f = MissionFacts(trainLeft: 2, weeksKnown: 4, lifts: true, liftSessions: 30, gapDays: 25, repeats: true, newExercise: true);
      final kinds = {for (final m in pickMissions(f, week: monday)) m.kind};
      expect(kinds, contains(MissionKind.back));
      expect(kinds.intersection({MissionKind.part, MissionKind.rep, MissionKind.fresh}), isEmpty);
    });

    test('saved and read back, broken rows are dropped', () {
      final w = MissionWeek(monday, week(1), [
        const Mission(MissionKind.part, 2, MissionTier.normal, part: MusclePart.calf).tick(week(0)),
        const Mission(MissionKind.mood, 2, MissionTier.easy, swapped: true, dropped: MissionKind.walk),
      ], eased: true);
      final back = MissionWeek.fromJson('2026-06-15', jsonDecode(jsonEncode(w.toJson())))!;
      expect((back.start, back.end, back.eased, back.signature), (w.start, w.end, true, w.signature));
      expect(back.items.first.done, monday);
      expect(back.shown, w.shown);
      expect(Mission.fromJson({'k': 'part', 'n': 2}), isNull);
      expect(Mission.fromJson({'k': 'dance', 'n': 2}), isNull);
      expect(MissionWeek.fromJson('x', w.toJson()), isNull);
      expect(MissionWeek.fromJson('2026-06-15', {'end': '2026-06-22', 'm': 3}), isNull);
    });
  });

  group('points', () {
    test('30 levels, each step is a little longer', () {
      final steps = [for (var i = 1; i < kLevels; i++) pointsForLevel(i + 1) - pointsForLevel(i)];
      for (var i = 1; i < steps.length; i++) {
        expect(steps[i], greaterThan(steps[i - 1]));
      }
      expect(pointsForLevel(2), 20);
      expect(levelForPoints(19), 1);
      expect(levelForPoints(20), 2);
      expect(levelForPoints(999999), kLevels);
      expect(const LevelView(999999).share, 1);
      setAppLanguage('en');
      final names = {for (var i = 1; i <= kLevels; i++) levelName(i)};
      expect(names.length, kLevels);
      expect(names, isNot(contains('')));
    });

    test('a second workout on a day gives nothing, a week has a ceiling', () {
      const all = WeekShow(active: 9, rest: 9, goal: 9, missions: 9);
      expect(all.points, 7 * 10 + 2 * 5 + 20 + 3 * 10);
    });

    test('a rest day counts only when planned, over, and after training', () {
      Map<DateTime, WeekShow> of(Set<DateTime> rest) =>
          showWeeks(active: {week(0)}, today: DateTime(2026, 6, 20), plannedRest: rest);
      expect(of({DateTime(2026, 6, 16)})[monday]!.rest, 1);
      expect(of({DateTime(2026, 6, 19)})[monday]!.rest, 0);
      expect(of({DateTime(2026, 6, 20)})[monday]!.rest, 0);
      expect(of({for (var d = 16; d < 19; d++) DateTime(2026, 6, d)})[monday]!.rest, kRestPerWeek);
    });

    test('broken rows are ignored', () {
      expect(WeekShow.fromJson([1, 2]), isNull);
      expect(WeekShow.fromJson(['a', 1, 1, 1]), isNull);
      expect(WeekShow.fromJson([99, 99, 99, 99])!.points, lessThanOrEqualTo(130));
    });
  });

  group('in the app', () {
    final today = todayDate();
    DateTime ago(int d, [int hour = 18]) => shiftDays(todayDate(), -d).add(Duration(hours: hour));

    LoggedSession lift(DateTime at, {String id = bench, double kg = 60, int reps = 8, String note = ''}) => LoggedSession(at, 1800, [
          LoggedExercise(id, fit.exerciseById(id)!.name, fit.exerciseById(id)!.primary,
              [LoggedSet(reps, kg, note: note), LoggedSet(reps, kg)]),
        ]);

    LoggedSession out(DateTime at, String id, double km) =>
        LoggedSession(at, (km * 400).round(), [LoggedExercise(id, id, 'quads', [LoggedSet(0, 0, sec: (km * 400).round(), km: km)])]);

    void place(List<Mission> items) =>
        fit.missionWeeks[fit.weekStartDate] = MissionWeek(fit.weekStartDate, shiftDays(fit.weekStartDate, 7), items);

    void log(LoggedSession s) {
      fit.sessions
        ..add(s)
        ..sort((a, b) => a.date.compareTo(b.date));
      fit.persistNow();
      fit.notifyListeners();
    }

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      ProgressReminder.instance.enabled = false;
      TrainReminder.instance.enabled = false;
      fit.resetAllData();
      setAppLanguage('en');
      fit.weekStartDay = today.weekday;
      fit.nudgeAsked = true;
      fit.cycleAsked = true;
      fit.profile.weeklyGoal = 3;
    });

    void history() {
      for (var i = 28; i >= 1; i--) {
        if (i % 7 == 2 || i % 7 == 4 || i % 7 == 6) fit.sessions.add(lift(ago(i)));
      }
    }

    void start() {
      fit.onboarded = true;
      fit.loadPlay(null);
      fit.notifyListeners();
    }

    test('nothing without a first entry, three after it', () {
      start();
      expect(fit.missionWeek, isNull);
      expect(fit.missionCardDue, isFalse);
      fit.saveMood(4);
      expect(fit.missionWeek!.items.length, 3);
      expect(fit.missionCardDue, isTrue);
    });

    test('missions tick from normal logs and stay ticked', () {
      history();
      start();
      place(const [
        Mission(MissionKind.mood, 1, MissionTier.easy),
        Mission(MissionKind.part, 2, MissionTier.normal, part: MusclePart.bicepsFront),
        Mission(MissionKind.rep, 1, MissionTier.stretch),
      ]);
      fit.saveMood(3);
      expect(fit.missionWeek!.doneCount, 1);
      fit.deleteMood(fit.moods.last);
      expect(fit.missionWeek!.doneCount, 1);
      log(lift(ago(0, 1), id: curl, kg: 10));
      expect(fit.missionWeek!.doneCount, 2);
      log(lift(ago(0, 2), reps: 9));
      expect(fit.missionWeek!.allDone, isTrue);
      expect(fit.missionCardDue, isTrue);
      expect(fit.missionWeek!.items.every((m) => m.done == today), isTrue);
    });

    test('every kind counts what it says', () {
      history();
      start();
      final w = fit.missionWeek!;
      int v(MissionKind k) => fit.missionValue(w, Mission(k, 9, MissionTier.easy));
      expect(v(MissionKind.walk), 0);
      log(out(ago(0, 1), 'outdoor-walk', 0.5));
      expect(v(MissionKind.walk), 0);
      log(out(ago(0, 2), 'outdoor-walk', 1.5));
      expect(v(MissionKind.walk), 1);
      log(out(ago(0, 3), 'outdoor-run', 2));
      log(out(ago(0, 4), 'outdoor-run', 2));
      expect(v(MissionKind.run), 1);
      expect(v(MissionKind.walk), 0);
      expect(v(MissionKind.back), 1);
      fit.markMobility();
      fit.markMobility();
      expect(v(MissionKind.mobility), 1);
      expect(v(MissionKind.rest), 0);
      final wake = DateTime.now();
      fit.saveSleep(bed: wake.subtract(const Duration(hours: 8)), wake: wake);
      expect((v(MissionKind.sleep), v(MissionKind.sleepLog)), (1, 1));
      for (final m in ['breakfast', 'lunch', 'dinner']) {
        fit.foodLog.add(FoodEntry(id: m, at: DateTime.now(), meal: Meal(m), name: m, per: const Macros(kcal: 500, protein: 60)));
      }
      expect((v(MissionKind.breakfast), v(MissionKind.meals)), (1, 1));
      fit.nutritionGoals = const NutritionGoals(protein: 100, waterMl: 500);
      fit.nutritionGoalsSet = true;
      expect(v(MissionKind.protein), 1);
      fit.addWater(500);
      expect(v(MissionKind.water), 1);
      fit.notes.add(GymNote(id: 'n', exerciseId: '', date: DateTime.now(), kind: NoteKind.note, text: 'good', createdAt: DateTime.now()));
      expect(v(MissionKind.note), 1);
      log(lift(ago(0, 5), id: curl));
      expect(v(MissionKind.fresh), 1);
    });

    test('a mission can be swapped once', () {
      history();
      start();
      final before = fit.missionWeek!.items;
      expect(fit.canSwapMission(0), isTrue);
      final next = fit.swapMissionAt(0)!;
      expect(next.kind, isNot(before[0].kind));
      expect(next.dropped, before[0].kind);
      expect(fit.canSwapMission(0), isFalse);
      expect(fit.swapMissionAt(0), isNull);
      expect(fit.missionWeek!.items[0].signature, next.signature);
      expect(fit.canSwapMission(1), isTrue);
    });

    test('a sick day changes the open training ones to calm ones and keeps done ones', () {
      history();
      start();
      place([
        const Mission(MissionKind.walk, 1, MissionTier.easy).tick(today),
        const Mission(MissionKind.part, 2, MissionTier.normal, part: MusclePart.calf),
        const Mission(MissionKind.rep, 1, MissionTier.stretch),
      ]);
      fit.setDayOff(today, 'sick');
      final w = fit.missionWeek!;
      expect(w.eased, isTrue);
      expect(w.items[0].kind, MissionKind.walk);
      expect(w.items.skip(1).any((m) => m.kind.moves), isFalse);
    });

    test('pain, pregnancy, heart and eating answers', () {
      history();
      start();
      expect(fit.missionCare, MissionCare.none);
      log(lift(ago(0, 1), note: 'shoulder pain'));
      expect(fit.missionCare, MissionCare.off);
      fit.sessions.removeLast();
      fit.persistNow();
      fit.setPlanSafety(const PlanSafety({HealthFact.pregnant}));
      expect(fit.missionCare, MissionCare.off);
      fit.setPlanSafety(const PlanSafety({HealthFact.heart}));
      expect(fit.missionCare, MissionCare.steady);
      for (var i = 1; i < 20; i++) {
        for (final m in ['breakfast', 'lunch', 'dinner']) {
          fit.foodLog.add(FoodEntry(id: '$i$m', at: ago(i, 9), meal: Meal(m), name: m, per: const Macros(kcal: 500, protein: 60)));
        }
      }
      fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
      final f = fit.missionFacts(week: fit.weekStartDate);
      for (var i = 0; i < 30; i++) {
        final items = pickMissions(f, week: week(i));
        expect(items.any((m) => m.kind.area == MissionArea.food || m.kind == MissionKind.walk), isFalse);
      }
    });

    test('hidden protein and water are never asked for', () {
      history();
      for (var i = 1; i < 28; i++) {
        for (final m in ['breakfast', 'lunch', 'dinner']) {
          fit.foodLog.add(FoodEntry(id: '$i$m', at: ago(i, 9), meal: Meal(m), name: m, per: const Macros(kcal: 500, protein: 30)));
        }
        fit.addWaterAt(ago(i, 9));
      }
      fit.nutritionGoals = const NutritionGoals(protein: 100);
      fit.nutritionGoalsSet = true;
      start();
      expect(fit.missionFacts(week: today).proteinOk, isTrue);
      expect(fit.missionFacts(week: today).waterOk, isTrue);
      fit.trackers.removeAll({Tracker.protein, Tracker.water});
      expect(fit.missionFacts(week: today).proteinOk, isFalse);
      expect(fit.missionFacts(week: today).waterOk, isFalse);
    });

    test('running limits: no extra run after a big jump', () {
      for (var i = 27; i >= 1; i--) {
        if (i % 7 == 2 || i % 7 == 5) fit.sessions.add(out(ago(i), 'outdoor-run', i < 7 ? 14 : 5));
      }
      start();
      expect(fit.missionFacts(week: today).runRoomKm, lessThan(1.5));
    });

    test('an own challenge for the same thing blocks it', () {
      history();
      start();
      fit.addChallenge(OwnMetric.mood, target: 5, days: 7);
      expect(fit.missionFacts(week: today).blocked, contains(MissionKind.mood));
    });

    test('no title or reason speaks of private things, weight loss or fasting', () {
      history();
      start();
      final bad = RegExp(r'cycle|period|ovulat|alcohol|drink|smok|weed|masturb|lose|loss|calor|kcal|\bfast|weigh(in|ing|t loss)|—|!', caseSensitive: false);
      for (final k in MissionKind.values) {
        for (final n in [1, 2, 5]) {
          for (final tier in MissionTier.values) {
            final m = Mission(k, n, tier, part: k == MissionKind.part ? MusclePart.calf : null);
            expect('${missionTitle(m)} ${missionWhy(fit.missionWeek!, m)}', isNot(matches(bad)), reason: k.name);
          }
        }
      }
    });

    test('a new week brings new ones, a missed one leaves no trace', () {
      history();
      start();
      final old = MissionWeek(shiftDays(today, -7), today, const [Mission(MissionKind.sleepLog, 2, MissionTier.easy)]);
      fit.missionWeeks
        ..clear()
        ..[old.start] = old;
      fit.persistNow();
      fit.notifyListeners();
      expect(fit.missionWeek!.start, today);
      final before = fit.level.points;
      expect(fit.missionWeeks[old.start]!.doneCount, 0);
      expect(fit.level.points, before);
    });

    test('hidden for the week, quiet for good after three weeks in a row', () {
      history();
      start();
      fit.hideMissions();
      expect(fit.missionCardDue, isFalse);
      expect(fit.missionsOnHome, isTrue);
      fit.hideMissions();
      fit.hideMissions();
      expect(fit.missionsOnHome, isFalse);
      fit.showMissions();
      expect(fit.missionCardDue, isTrue);
    });

    test('someone with a history starts at a fair level without a celebration', () {
      history();
      start();
      final level = fit.level;
      expect(level.points, greaterThanOrEqualTo(4 * 30 + 3 * 20));
      expect(level.level, greaterThan(3));
      expect(fit.newLevel, isNull);
    });

    test('nobody drops below the level they had before', () {
      expect(welcomePoints(0, 0), 0);
      expect(levelForPoints(60 + welcomePoints(140, 60)), 15);
      expect(welcomePoints(20, 100000), 0);
      expect(levelForPoints(welcomePoints(5000, 0)), kWelcomeLevelMost);
      fit.resetAllData();
      fit.onboarded = true;
      final old = fit.toJson()..remove('play');
      old['sessions'] = [
        for (var i = 0; i < 95; i++)
          LoggedSession(DateTime(2024, 1, 1).add(Duration(hours: i)), 1800, [
            LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)]),
          ]).toJson(),
      ];
      expect(fit.tryApplyBackup(jsonDecode(jsonEncode(old)) as Map<String, dynamic>), isTrue);
      expect(fit.level.level, greaterThanOrEqualTo(10));
      expect(fit.newLevel, isNull, reason: 'no party for old workouts');
      final again = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      final before = fit.level.points;
      expect(fit.tryApplyBackup(again), isTrue);
      expect(fit.level.points, before, reason: 'the gift is given once');
    });

    test('a new level is told once', () {
      start();
      fit.saveMood(4);
      expect(fit.level.level, 1);
      place([for (final k in [MissionKind.walk, MissionKind.note, MissionKind.sore]) Mission(k, 1, MissionTier.easy).tick(today)]);
      fit.persistNow();
      fit.notifyListeners();
      expect(fit.newLevel, 2);
      fit.levelTold();
      expect(fit.newLevel, isNull);
    });

    test('one point rule per day, and nothing is taken away', () {
      start();
      log(lift(ago(0, 1)));
      final one = fit.level.points;
      expect(one, kPointsActiveDay);
      log(lift(ago(0, 2), kg: 200, reps: 30));
      expect(fit.level.points, one);
      fit.sessions.clear();
      fit.persistNow();
      fit.notifyListeners();
      expect(fit.level.points, one);
      log(lift(ago(0, 3)));
      expect(fit.level.points, one);
    });

    test('a big import raises the level quietly', () {
      start();
      log(lift(ago(0, 1)));
      for (var i = 400; i > 0; i -= 2) {
        fit.sessions.add(lift(ago(i)));
      }
      fit.sessions.sort((a, b) => a.date.compareTo(b.date));
      fit.persistNow();
      fit.notifyListeners();
      expect(fit.level.level, greaterThan(8));
      expect(fit.newLevel, isNull);
    });

    test('lowering the own goal later does not rewrite old weeks', () {
      fit.profile.weeklyGoal = 6;
      history();
      start();
      final before = fit.level.points;
      fit.profile.weeklyGoal = 1;
      fit.persistNow();
      fit.notifyListeners();
      expect(fit.level.points - before, lessThanOrEqualTo(2 * kPointsWeekGoal));
    });

    test('kept in backups, cleared by a reset, silent when switched off', () {
      history();
      start();
      fit.swapMissionAt(1);
      fit.hideMissions();
      final sign = fit.missionWeek!.signature, points = fit.level.points;
      final data = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      fit.resetAllData();
      expect(fit.missionWeeks, isEmpty);
      expect(fit.showWeekLog, isEmpty);
      expect(fit.playJson(), isNull);
      expect(fit.tryApplyBackup(data), isTrue);
      expect(fit.missionWeek!.signature, sign);
      expect(fit.level.points, points);
      expect(fit.missionCardDue, isFalse);
      fit.setLevelsOn(false);
      expect(fit.showsLevel, isFalse);
      fit.toggleGamification();
      expect(fit.missionWeek, isNull);
      final merged = mergeStates(data, jsonDecode(jsonEncode(data)) as Map<String, dynamic>, incomingNewer: true);
      expect(((merged['play'] as Map)['weeks'] as Map).values.first['m'], hasLength(3));
      data.remove('play');
      expect(fit.tryApplyBackup(data), isTrue);
    });

    test('two devices with different ticks keep three missions', () {
      history();
      start();
      final a = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      place([for (final m in fit.missionWeek!.items) m.tick(today)]);
      final b = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      final weeks = (mergeStates(a, b, incomingNewer: true)['play'] as Map)['weeks'] as Map;
      expect(weeks.values.last['m'], hasLength(3));
    });

    for (final (w, h, scale) in [(320.0, 640.0, 1.3), (320.0, 640.0, 1.6), (360.0, 780.0, 1.3), (360.0, 780.0, 1.6)]) {
      testWidgets('card, page, sheets and level at ${w.toInt()}x${h.toInt()}, text $scale', (tester) async {
        tester.view
          ..physicalSize = Size(w, h)
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(() {
          tester.view.reset();
          tester.platformDispatcher.clearAllTestValues();
        });
        history();
        fit.soreAsk = false;
        start();
        fit.refreshAwards(silent: true);
        fit.pendingAwards.clear();
        fit.closeEvening();
        fit.goHome();
        Future<void> settle() async {
          for (var i = 0; i < 12; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
          expect(tester.takeException(), isNull);
        }

        await tester.pumpWidget(const GymManeApp());
        await settle();
        await tester.scrollUntilVisible(find.byType(MissionCard), 120, scrollable: find.byType(Scrollable).first);
        await settle();
        expect(find.byType(MissionCard), findsOneWidget);
        expect(find.text(t.misTitle), findsOneWidget);
        BuildContext ctx() => tester.element(find.byType(Scaffold).first);
        for (var i = 0; i < 3; i++) {
          showMissionSheet(ctx(), i);
          await settle();
          expect(find.text(missionTitle(fit.missionWeek!.items[i])), findsWidgets);
          Navigator.of(ctx()).popUntil((r) => r.isFirst);
          await settle();
        }
        fit.goChallenges();
        await settle();
        expect(find.byType(MissionSection), findsOneWidget);
        expect(find.byType(MissionRow), findsNWidgets(3));
        fit.goSettings();
        await settle();
        expect(find.byType(LevelLine), findsOneWidget);
        showLevelSheet(ctx());
        await settle();
        await tester.drag(find.byType(LevelSheet), const Offset(0, -500));
        await settle();
        Navigator.of(ctx()).popUntil((r) => r.isFirst);
        fit.setLevelsOn(false);
        await settle();
        expect(find.byType(LevelLine), findsNothing);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 6));
      });
    }

    testWidgets('swap and hide by tapping, a new level shows one message', (tester) async {
      history();
      fit.soreAsk = false;
      start();
      fit.refreshAwards(silent: true);
      fit.pendingAwards.clear();
      fit.closeEvening();
      fit.goHome();
      Future<void> settle([int n = 12]) async {
        for (var i = 0; i < n; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      await tester.pumpWidget(const GymManeApp());
      await settle();
      final first = missionTitle(fit.missionWeek!.items.first);
      await tester.scrollUntilVisible(find.text(first), 120, scrollable: find.byType(Scrollable).first);
      await Scrollable.ensureVisible(tester.element(find.text(first)), alignment: 0.5);
      await settle();
      await tester.tap(find.text(first));
      await settle();
      await tester.tap(find.text(t.misSwap));
      await settle();
      expect(find.text(t.misSwapped), findsOneWidget);
      expect(missionTitle(fit.missionWeek!.items.first), isNot(first));
      Navigator.of(tester.element(find.byType(MissionSheet))).pop();
      await settle();
      await tester.tap(find.bySemanticsLabel(t.misHide));
      await settle();
      expect(find.text(t.misTitle), findsNothing);
      while (fit.newLevel == null) {
        final weeks = [...fit.showWeekLog.keys]..sort();
        final w = shiftDays(weeks.first, -7);
        fit.showWeekLog[w] = const WeekShow(active: 3, rest: 2);
      }
      final now = fit.newLevel!;
      fit.notifyListeners();
      await settle(60);
      expect(find.text(t.lvUp(now, levelName(now))), findsOneWidget);
      expect(fit.newLevel, isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });
}
