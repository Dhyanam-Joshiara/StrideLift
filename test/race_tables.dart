import 'dart:math' as math;

import 'package:gymmane/models/race_data.dart';
import 'package:gymmane/models/race_plan.dart';
import 'package:gymmane/models/run_plan.dart';

typedef Person = ({String name, RaceSize size, int days, int weeks, StationClass c, bool doubles});

List<Person> peopleFor(RaceKind k) {
  final d = k.dayChoices, w = k.weekChoices;
  return [
    (name: 'Beginner', size: RaceSize.gentle, days: d.first, weeks: w.last, c: StationClass.women, doubles: true),
    (name: 'Normal', size: RaceSize.normal, days: k.usualDays, weeks: w[w.length ~/ 2], c: StationClass.men, doubles: false),
    (name: 'Advanced', size: RaceSize.normal, days: d.last, weeks: w.first, c: StationClass.menPro, doubles: false),
  ];
}

final kFrom = DateTime(2026, 1, 5);

RacePlan planFor(RaceKind k, Person p) => RacePlan(
    kind: k,
    weeks: p.weeks,
    days: RacePlan.usualDays(k, p.days),
    from: kFrom,
    race: addDays(kFrom, p.weeks * 7 - 1),
    size: p.size,
    stationClass: p.c,
    doubles: p.doubles);

String _pad(List<List<String>> rows) {
  final out = StringBuffer();
  out.writeln('| ${rows.first.join(' | ')} |');
  out.writeln('|${rows.first.map((_) => '---').join('|')}|');
  for (final r in rows.skip(1)) {
    out.writeln('| ${r.join(' | ')} |');
  }
  return out.toString();
}

String _h(num minutes) => (minutes / 60).toStringAsFixed(1);

List<RaceSession> weekOf(RacePlan p, int i) =>
    [for (final s in p.weekSessions(addDays(p.monday, 7 * i), (_) => false)) if (!s.session.isRace) s.session];

String raceTable(RacePlan p) {
  final rows = [
    p.kind.tri
        ? ['Week', 'Hours', 'Swim', 'Ride', 'Run', 'Strength', 'Longest ride', 'Longest run']
        : ['Week', 'Hours', 'Run min', 'Longest run', 'Strength', 'Run and stations'],
  ];
  for (var i = 0; i < p.weeks; i++) {
    final week = weekOf(p, i);
    int of(RaceWork w) => week.fold(0, (a, s) => a + s.minutesOf(w));
    int most(RaceWork w) => week.fold(0, (a, s) => math.max(a, s.minutesOf(w)));
    final run = week.fold(0, (a, s) => a + s.runMinutes);
    final hours = _h(week.fold(0, (a, s) => a + s.minutes));
    final mark = i == p.weeks - 1 ? ' race' : i >= p.building ? ' less' : p.restWeek(i) ? ' easier' : '';
    final mix = week.map((s) => s.kind == RaceDayKind.mix || s.kind == RaceDayKind.rehearsal ? s.mix : null).nonNulls.firstOrNull;
    rows.add(p.kind.tri
        ? ['${i + 1}$mark', hours, for (final w in [RaceWork.swim, RaceWork.ride, RaceWork.run, RaceWork.strength]) '${of(w)}', '${most(RaceWork.ride)}', '${most(RaceWork.run)}']
        : ['${i + 1}$mark', hours, '$run', '${most(RaceWork.run)}', '${of(RaceWork.strength)}', mix == null ? '' : '${mix.rounds.length} x ${mix.rounds.first.meters} m, ${mix.minutes} min']);
  }
  return _pad(rows);
}

String runTable(RunGoal goal, int days) {
  final plan = RunPlan(goal: goal, days: RunPlan.usualDays[days]!, from: DateTime(2026, 1, 5));
  final rows = [
    ['Week', 'Run minutes', 'Longest', 'Runs']
  ];
  for (var i = 0; i < plan.weeks; i++) {
    final runs = [for (final k in RunPlan.slots[days]!) plan.runFor(k, i)];
    rows.add([
      '${i + 1}${i == plan.weeks - 1 ? ' race' : plan.restWeek(i) ? ' easier' : ''}',
      '${runs.fold(0, (a, r) => a + r.minutes)}',
      '${runs.map((r) => r.minutes).reduce(math.max)}',
      runs.map((r) => '${r.kind.name} ${r.minutes}').join(', '),
    ]);
  }
  return _pad(rows);
}

String _name(RaceKind k) => switch (k) {
      RaceKind.stations => 'For Hyrox races',
      RaceKind.sprint => 'Triathlon, sprint',
      RaceKind.olympic => 'Triathlon, olympic',
      RaceKind.halfTri => 'Triathlon, half',
      RaceKind.fullTri => 'Triathlon, full',
    };

String allTables() {
  final out = StringBuffer();
  for (final k in RaceKind.values) {
    out.writeln('### ${_name(k)}\n');
    for (final p in peopleFor(k)) {
      final plan = planFor(k, p);
      final size = p.size == RaceSize.gentle ? 'lower' : 'normal';
      out
        ..writeln('**${p.name}:** ${p.weeks} weeks, ${p.days} days a week, $size time${p.doubles && !k.tri ? ', as a pair' : ''}\n')
        ..writeln(raceTable(plan));
    }
  }
  for (final (g, name) in [
    (RunGoal.faster5k, 'A faster 5 km'),
    (RunGoal.tenK, '10 km'),
    (RunGoal.half, 'Half marathon'),
    (RunGoal.marathon, 'Marathon'),
  ]) {
    out.writeln('### $name\n');
    for (final (days, who) in [(3, 'Beginner'), (4, 'Normal'), (5, 'Advanced')]) {
      out
        ..writeln('**$who:** $days runs a week\n')
        ..writeln(runTable(g, days));
    }
  }
  return out.toString().trimRight();
}
