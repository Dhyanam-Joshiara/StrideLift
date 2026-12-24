import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/race_data.dart';
import 'package:gymmane/models/race_plan.dart';
import 'package:gymmane/models/run_plan.dart';

import 'race_tables.dart';

bool never(DateTime d) => false;

Iterable<RacePlan> everyPlan({bool race = true}) sync* {
  for (final k in RaceKind.values) {
    for (final w in k.weekChoices) {
      for (final d in k.dayChoices) {
        for (final s in RaceSize.values) {
          yield RacePlan(
              kind: k,
              weeks: w,
              days: RacePlan.usualDays(k, d),
              from: kFrom,
              size: s,
              race: race ? addDays(kFrom, w * 7 - 1) : null);
        }
      }
    }
  }
}

String label(RacePlan p, int i) => '${p.kind.name} ${p.weeks} weeks ${p.days.length} days ${p.size.name}, week ${i + 1}';

void main() {
  group('every programme stays inside healthy limits', () {
    test('run and total minutes grow slowly', () {
      for (final p in everyPlan()) {
        var topRun = 0, topAll = 0, topLong = 0;
        for (var i = 0; i < p.weeks; i++) {
          final week = weekOf(p, i);
          final run = week.fold(0, (a, s) => a + s.runMinutes);
          final all = week.fold(0, (a, s) => a + s.minutes);
          final long = week.fold(0, (a, s) => math.max(a, s.minutesOf(RaceWork.run)));
          if (i > 0) {
            expect(run, lessThanOrEqualTo(math.max(topRun * 1.12, topRun + 20)), reason: 'run, ${label(p, i)}');
            expect(all, lessThanOrEqualTo(math.max(topAll * 1.12, topAll + 26)), reason: 'all, ${label(p, i)}');
            expect(long, lessThanOrEqualTo(math.max(topLong * 1.1, topLong + 15)), reason: 'long, ${label(p, i)}');
          }
          topRun = math.max(topRun, run);
          topAll = math.max(topAll, all);
          topLong = math.max(topLong, long);
        }
      }
    });

    test('never two hard or big days in a row, not even over the weekend', () {
      for (final p in everyPlan()) {
        final heavy = [
          for (var i = 0; i < p.weeks; i++)
            for (final s in p.weekSessions(addDays(p.monday, 7 * i), never))
              if (s.session.heavy || s.session.isRace) s.day,
        ];
        for (var i = 1; i < heavy.length; i++) {
          expect(daysApart(heavy[i - 1], heavy[i]), greaterThan(1), reason: '${p.kind.name} ${p.days} ${heavy[i]}');
        }
        expect(p.closeBigDays, isEmpty);
      }
    });

    test('there is an easier week at least every sixth week and the last weeks get lighter', () {
      for (final p in everyPlan()) {
        var since = 0;
        for (var i = 0; i < p.building; i++) {
          since = p.restWeek(i) ? 0 : since + 1;
          expect(since, lessThanOrEqualTo(5), reason: label(p, i));
          if (p.restWeek(i)) expect(p.weekMinutes(i), lessThan(math.max(p.weekMinutes(i - 1) * .87, 125)), reason: label(p, i));
        }
        final last = [for (var i = p.building - 1; i < p.weeks; i++) weekOf(p, i).fold(0, (a, s) => a + s.minutes)];
        for (var i = 1; i < last.length; i++) {
          expect(last[i], lessThan(last[i - 1] * .85), reason: '${p.kind.name} ${p.weeks} $last');
        }
      }
    });

    test('the long run is at most about two thirds of the run minutes', () {
      for (final p in everyPlan()) {
        if (!p.kind.tri || p.days.length < 5) continue;
        for (var i = 0; i < p.building; i++) {
          final week = weekOf(p, i);
          final run = week.fold(0, (a, s) => a + s.runMinutes);
          final long = week.fold(0, (a, s) => math.max(a, s.minutesOf(RaceWork.run)));
          expect(long / run, lessThan(.66), reason: label(p, i));
        }
      }
    });

    test('caps for the longest sessions', () {
      for (final p in everyPlan()) {
        for (var i = 0; i < p.weeks; i++) {
          for (final s in p.plainWeek(i)) {
            expect(s.minutesOf(RaceWork.run), lessThanOrEqualTo(150));
            expect(s.minutesOf(RaceWork.ride), lessThanOrEqualTo(300));
            expect(s.minutesOf(RaceWork.strength), lessThanOrEqualTo(50));
          }
        }
      }
    });

    test('the running plans grow slowly too', () {
      for (final goal in RunGoal.values.skip(1)) {
        for (final days in RunPlan.slots.keys) {
          final p = RunPlan(goal: goal, days: RunPlan.usualDays[days]!, from: kFrom);
          var top = 0, topLong = 0;
          for (var i = 0; i < p.weeks; i++) {
            final runs = [for (final k in RunPlan.slots[days]!) p.runFor(k, i)];
            final all = runs.fold(0, (a, r) => a + r.minutes), long = runs.last.minutes;
            if (i > 0) {
              expect(all, lessThanOrEqualTo(math.max(top * 1.12, top + 24)), reason: '${goal.name} $days week ${i + 1}');
              expect(long, lessThanOrEqualTo(math.max(topLong * 1.13, topLong + 10)), reason: '${goal.name} $days week ${i + 1}');
            }
            top = math.max(top, all);
            topLong = math.max(topLong, long);
          }
        }
      }
    });
  });

  group('dates', () {
    test('nothing the day before the race, only easy things close to it', () {
      for (final p in everyPlan()) {
        final race = p.race!;
        final close = [
          for (var i = p.weeks - 2; i < p.weeks; i++) ...p.weekSessions(addDays(p.monday, 7 * i), never),
        ].where((s) => daysApart(s.day, race) < 4 && !s.session.isRace);
        for (final s in close) {
          expect(daysApart(s.day, race), greaterThan(1));
          expect(s.session.kind, RaceDayKind.easier);
          expect(s.session.minutes, lessThanOrEqualTo(30));
        }
        expect(p.weekSessions(runMonday(race), never).last.session.isRace, isTrue);
      }
    });

    test('a race in the middle of the week works for every weekday', () {
      for (var d = 0; d < 7; d++) {
        final race = addDays(kFrom, 11 * 7 + d);
        final fit = RacePlan.fitTo(RaceKind.olympic, 12, kFrom, race: race);
        expect((fit.start, fit.weeks, fit.first), (PlanStart.now, 12, 0));
        final p = RacePlan(kind: RaceKind.olympic, weeks: 12, days: const [1, 2, 3, 5, 7], from: fit.from, race: race);
        final all = [for (var i = 0; i < 12; i++) ...p.weekSessions(addDays(p.monday, 7 * i), never)];
        expect(all.last.day, race);
        expect(all.where((s) => s.session.isRace), hasLength(1));
        for (final s in all.where((s) => !s.session.isRace && daysApart(s.day, race) < 7)) {
          expect(s.session.heavy, isFalse, reason: '${s.day}');
        }
      }
    });

    test('plenty of time starts later, little time joins late or warns', () {
      DateTime inWeeks(int w) => addDays(kFrom, 7 * w - 1);
      final later = RacePlan.fitTo(RaceKind.fullTri, 24, kFrom, race: inWeeks(40));
      expect((later.start, later.from), (PlanStart.later, addDays(kFrom, 16 * 7)));
      final late = RacePlan.fitTo(RaceKind.fullTri, 27, kFrom, race: inWeeks(22));
      expect((late.start, late.weeks, late.first), (PlanStart.late, 24, 2));
      final short = RacePlan.fitTo(RaceKind.fullTri, 24, kFrom, race: inWeeks(10));
      expect((short.start, short.first), (PlanStart.tooShort, 14));
      expect(short.better, addDays(inWeeks(10), 14 * 7));
      expect(RacePlan.fitTo(RaceKind.stations, 12, kFrom).from, kFrom);
    });

    test('a start late in the week waits for Monday', () {
      expect(RacePlan.fitTo(RaceKind.olympic, 12, addDays(kFrom, 5)).from, addDays(kFrom, 7));
    });
  });

  group('sick days and moves', () {
    final plan = RacePlan(kind: RaceKind.halfTri, weeks: 16, days: const [1, 2, 3, 5, 7], from: kFrom);

    test('a sick day moves to a free day as something easier', () {
      final week = addDays(kFrom, 28);
      final sick = addDays(week, 1);
      final out = plan.weekSessions(week, (d) => d == sick);
      expect(out.map((s) => s.day.weekday), [1, 3, 4, 5, 7]);
      final moved = out[2].session;
      expect((moved.kind, moved.heavy, moved.parts.single.work), (RaceDayKind.easier, false, RaceWork.ride));
      expect(moved.minutes, lessThan(plan.sessionFor(RaceSlot.ride, 4).minutes));
    });

    test('three sick days repeat the week without a race and make the next one lighter', () {
      bool sick(DateTime d) => !d.isBefore(kFrom) && d.isBefore(addDays(kFrom, 3));
      final next = addDays(kFrom, 7);
      expect(plan.weekOn(next, sick), 0);
      final raced = plan.copyWith(race: () => addDays(kFrom, 16 * 7 - 1));
      expect(raced.weekOn(next, sick), 1);
      int minutes(bool Function(DateTime) s) => raced.weekSessions(next, s).fold(0, (a, x) => a + x.session.minutes);
      expect(minutes(sick), lessThan(minutes(never) * .9));
      expect(raced.weekSessions(next, sick).any((s) => s.session.heavy), isFalse);
    });

    test('a session can move to a free day or trade places', () {
      final free = plan.copyWith(moves: [(addDays(kFrom, 6), addDays(kFrom, 5))]).weekSessions(kFrom, never);
      expect(free.map((s) => s.day.weekday), [1, 2, 3, 5, 6]);
      expect(free.last.session.kind, RaceDayKind.brick);
      final trade = plan.copyWith(moves: [(addDays(kFrom, 4), kFrom)]).weekSessions(kFrom, never);
      expect((trade.first.session.kind, trade[3].session.kind), (RaceDayKind.longRun, RaceDayKind.swimRun));
    });

    test('running plans can move a run too', () {
      final p = RunPlan(goal: RunGoal.half, days: const [2, 4, 7], from: kFrom, moves: [(addDays(kFrom, 6), addDays(kFrom, 5))]);
      expect(p.weekRuns(kFrom, never).map((r) => (r.day.weekday, r.run.kind)),
          [(2, RunKind.quality), (4, RunKind.easy), (6, RunKind.long)]);
      expect(RunPlan.fromJson(p.toJson())!.weekRuns(kFrom, never).last.day.weekday, 6);
    });

    test('hard days next to each other are noticed', () {
      expect(RacePlan.clashesIn(RaceKind.halfTri, const [1, 2, 3, 6, 7]), [(6, 7)]);
      expect(RacePlan.clashesIn(RaceKind.stations, const [1, 4, 5, 7]), [(7, 1)]);
    });

    test('the easier version is never longer and never hard', () {
      for (final p in everyPlan(race: false)) {
        for (var i = 0; i < p.weeks; i++) {
          for (final s in p.plainWeek(i)) {
            final e = s.easier!;
            expect(e.heavy, isFalse);
            expect(e.minutes, lessThanOrEqualTo(math.max(20, s.minutes)));
            expect(e.parts.every((x) => x.feel == RaceFeel.easy && x.mix == null), isTrue);
          }
        }
      }
    });
  });

  group('stations', () {
    test('the race has eight runs and eight stations in the official order', () {
      final race = RacePlan.raceMix(StationClass.women);
      expect(race.rounds.map((r) => r.meters), List.filled(8, 1000));
      expect(race.rounds.map((r) => (r.target.id, r.target.meters, r.target.reps, r.target.kg)), [
        ('skierg', 1000, 0, 0.0),
        ('sled-push', 50, 0, 102.0),
        ('sled-pull', 50, 0, 78.0),
        ('burpee-broad-jump', 80, 0, 0.0),
        ('rowing', 1000, 0, 0.0),
        ('kettlebell-farmer-carry', 200, 0, 16.0),
        ('sandbag-lunge', 100, 0, 10.0),
        ('wall-ball', 0, 100, 4.0),
      ]);
      List<double> kg(StationClass c) =>
          [for (final r in RacePlan.raceMix(c).rounds) if (r.target.kg > 0) r.target.kg];
      expect(kg(StationClass.men), [152, 103, 24, 20, 6]);
      expect(kg(StationClass.womenPro), [152, 103, 24, 20, 6]);
      expect(kg(StationClass.menPro), [202, 153, 32, 30, 9]);
      expect(kg(StationClass.mixed), [152, 103, 24, 20, 6]);
    });

    test('every station comes up in training, never more or heavier than the race', () {
      for (final p in everyPlan().where((p) => !p.kind.tri)) {
        final seen = <Station>{};
        for (var i = 0; i < p.building; i++) {
          final mix = p.mixFor(i, light: p.restWeek(i));
          expect(mix.rounds.map((r) => r.station.index), orderedEquals([...mix.rounds.map((r) => r.station.index)]..sort()));
          for (final r in mix.rounds) {
            if (i < p.building - 1) seen.add(r.station);
            expect(r.meters, lessThanOrEqualTo(1000));
            expect(r.target.kg, lessThanOrEqualTo(r.station.kg(p.stationClass)));
            expect(r.target.meters, lessThanOrEqualTo(r.station.meters));
            expect(r.target.reps, lessThanOrEqualTo(r.station.reps));
            expect(r.target.meters + r.target.reps, greaterThan(0));
          }
        }
        expect(seen, Station.values.toSet(), reason: '${p.weeks} weeks ${p.size.name}');
        expect(p.mixFor(p.building - 1).rounds, hasLength(8));
      }
    });

    test('a gym without a sled gets another exercise', () {
      final race = RacePlan.raceMix(StationClass.men, missing: {Station.sledPush, Station.row});
      expect((race.rounds[1].target.id, race.rounds[1].target.reps, race.rounds[1].swapped), ('gFyFj9z', 40, true));
      expect((race.rounds[4].target.id, race.rounds[4].target.sec), ('cycling', 300));
    });

    test('pairs share the stations', () {
      RacePlan of(bool two) => RacePlan(
          kind: RaceKind.stations, weeks: 12, days: const [2, 4, 5, 7], from: kFrom, size: RaceSize.normal, doubles: two);
      final one = of(false).mixFor(8), two = of(true).mixFor(8);
      expect(two.meters, one.meters);
      expect(two.rounds.last.target.reps + two.rounds.last.target.meters,
          lessThan(one.rounds.last.target.reps + one.rounds.last.target.meters));
    });

    test('every exercise used by the programmes is in the catalogue', () {
      final known = {for (final e in kExercises) e.id};
      for (final id in [
        for (final s in Station.values) ...[s.id, s.swap],
        for (final list in [...kStationStrength, ...kTriStrength]) ...list.expand((x) => x),
      ]) {
        expect(known, contains(id));
      }
    });

    test('a guide keeps its stations when it is saved', () {
      final guide = RacePlan.raceMix(StationClass.men).guide(indoor: true);
      final back = IntervalPlan.fromJson(guide.toJson())!;
      expect((back.indoor, back.stations.length, back.steps.length, back.rounds), (true, 8, 16, 8));
      expect(back.stations[1].kg, 152);
      expect(IntervalPlan.fromJson({...guide.toJson()}..remove('st')), isNull);
    });
  });

  test('plans survive saving, and nonsense is refused', () {
    for (final p in everyPlan()) {
      final full = p.copyWith(missing: {Station.row}, moves: [(kFrom, addDays(kFrom, 1))], first: 2);
      final back = RacePlan.fromJson(full.toJson())!;
      expect(back.toJson(), full.toJson());
      expect(back.weekSessions(kFrom, never).map((s) => (s.day, s.session.kind, s.session.minutes)),
          full.weekSessions(kFrom, never).map((s) => (s.day, s.session.kind, s.session.minutes)));
    }
    final good = everyPlan().first.toJson();
    for (final bad in <Object?>[
      null,
      'x',
      {...good, 'k': 'moon'},
      {...good, 'w': 9},
      {...good, 'd': [1]},
      {...good, 's': 'soon'},
    ]) {
      expect(RacePlan.fromJson(bad), isNull);
    }
    expect(RacePlan.fromJson({...good, 'c': 'x', 'no': ['y', 'row'], 'm': 'z', 'f': 99})!.missing, {Station.row});
  });

  group('what was done', () {
    final plan = RacePlan(kind: RaceKind.halfTri, weeks: 16, days: const [1, 2, 3, 5, 7], from: kFrom);
    final week = plan.weekSessions(kFrom, never);
    ({DoneWork work, String log}) did(int day, RaceWork w, int min, String id) =>
        (work: (day: addDays(kFrom, day), work: w, minutes: min), log: id);

    test('each part of a day is ticked on its own', () {
      final out = matchWork(week, [did(0, RaceWork.swim, 20, 'swim'), did(6, RaceWork.run, 12, 'run')]);
      expect(out.first, ['swim', null]);
      expect(out.last, [null, 'run']);
    });

    test('the day before or after counts when it was long enough', () {
      final ride = week[1].session.minutes;
      expect(matchWork(week, [did(2, RaceWork.ride, ride, 'late')])[1], ['late']);
      expect(matchWork(week, [did(2, RaceWork.ride, ride ~/ 3, 'short')])[1], [null]);
      expect(matchWork(week, [did(3, RaceWork.ride, ride, 'too late')])[1], [null]);
    });
  });

  test('hours shown before the start fit the programme', () {
    for (final p in everyPlan()) {
      final h = p.hours;
      expect(h.first, lessThanOrEqualTo(h.peak));
      expect(h.usual, lessThanOrEqualTo(h.peak));
      expect(h.peak, lessThan(14.5), reason: label(p, 0));
    }
    double peak(RaceKind k, RaceSize s) => RacePlan(
        kind: k, weeks: k.weekChoices.last, days: RacePlan.usualDays(k, k.usualDays), from: kFrom, size: s).hours.peak;
    for (final k in RaceKind.values) {
      expect(peak(k, RaceSize.gentle), lessThan(peak(k, RaceSize.normal)));
    }
  });

  test('the tables in docs/RACES.md show the real programmes', () {
    final file = File('docs/RACES.md');
    final text = file.readAsStringSync();
    const from = '<!-- tables -->', to = '<!-- end of tables -->';
    final a = text.indexOf(from), b = text.indexOf(to);
    expect(a > 0 && b > a, isTrue);
    final fresh = '$from\n\n${allTables()}\n';
    if (Platform.environment['WRITE_TABLES'] == '1') {
      file.writeAsStringSync(text.replaceRange(a, b, fresh));
    } else {
      expect(text.substring(a, b), fresh, reason: 'run with WRITE_TABLES=1');
    }
  });
}
