import 'dart:math' as math;

import 'best_efforts.dart';
import 'interval_plan.dart';

enum RunGoal {
  first5k(5000, 9, 0, 0, 0),
  faster5k(5000, 8, 4, 5, 30),
  tenK(10000, 10, 4, 5, 25),
  half(kHalfMeters, 12, 6, 8, 50),
  marathon(kMarathonMeters, 16, 10, 12, 75);

  const RunGoal(this.meters, this.weeks, this.minWeeks, this.baseKm, this.baseMinutes);

  final double meters;
  final int weeks;
  final int minWeeks;
  final double baseKm;
  final int baseMinutes;

  double get km => meters / 1000;
  RunGoal? get shorter => switch (this) { marathon => half, half => tenK, tenK || faster5k => first5k, first5k => null };

  static RunGoal? forKm(double km) =>
      km < 7 ? null : km <= 12 ? tenK : km <= 25 ? half : km <= 43 ? marathon : null;
}

const kSlowMinPerKm = 7.5;
const kRunGrowth = 1.1;

const kRunFactors = <RunGoal, List<double>>{
  RunGoal.faster5k: [.78, .84, .91, .68, .92, 1, .74, .50],
  RunGoal.tenK: [.70, .77, .84, .62, .86, .93, 1, .72, .78, .45],
  RunGoal.half: [.66, .72, .78, .58, .80, .87, .94, .68, .94, 1, .72, .42],
  RunGoal.marathon: [.62, .65, .70, .54, .74, .80, .86, .63, .88, .94, 1, .72, .97, .78, .60, .38],
};

const kLongPeak = <RunGoal, List<int>>{
  RunGoal.faster5k: [55, 60, 65],
  RunGoal.tenK: [65, 70, 80],
  RunGoal.half: [100, 100, 105],
  RunGoal.marathon: [160, 170, 180],
};

const kEasyPeak = <RunGoal, List<int>>{
  RunGoal.faster5k: [35, 40, 40],
  RunGoal.tenK: [40, 45, 45],
  RunGoal.half: [45, 50, 50],
  RunGoal.marathon: [50, 55, 60],
};

const kRunLadder = <({int reps, int run, int walk})>[
  (reps: 8, run: 60, walk: 90),
  (reps: 7, run: 90, walk: 90),
  (reps: 6, run: 120, walk: 90),
  (reps: 5, run: 180, walk: 90),
  (reps: 4, run: 300, walk: 120),
  (reps: 3, run: 420, walk: 90),
  (reps: 2, run: 720, walk: 120),
  (reps: 1, run: 1620, walk: 0),
  (reps: 1, run: 1800, walk: 0),
];

enum RunKind { walkRun, easy, long, quality, steady, recovery, race }

class PlannedRun {
  const PlannedRun(this.kind, this.steps);

  final RunKind kind;
  final List<RunStep> steps;

  int get sec => steps.fold(0, (a, s) => a + s.sec);
  int get minutes => (sec / 60).round();
  List<RunStep> get work => [for (final s in steps) if (s.kind == RunStepKind.work) s];
  IntervalPlan? get guide => steps.isEmpty ? null : IntervalPlan.guided(steps, walks: kind == RunKind.walkRun);
}

typedef DatedRun = ({DateTime day, PlannedRun run});

enum PlanStart { now, later, late, tooShort }

DateTime runMonday(DateTime d) => DateTime(d.year, d.month, d.day - (d.weekday - 1));

DateTime addDays(DateTime d, int by) => DateTime(d.year, d.month, d.day + by);

int daysApart(DateTime a, DateTime b) =>
    DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

List<(DateTime, DateTime)> readMoves(Object? raw) => [
      for (final m in raw is List ? raw : const [])
        if (m is List && m.length == 2)
          if ((DateTime.tryParse('${m[0]}'), DateTime.tryParse('${m[1]}')) case (final a?, final b?))
            (DateTime(a.year, a.month, a.day), DateTime(b.year, b.month, b.day)),
    ];

List<Object?> movesJson(List<(DateTime, DateTime)> moves) => [
      for (final (a, b) in moves) [dayText(a), dayText(b)],
    ];

void applyMoves<T>(Map<DateTime, T> out, List<(DateTime, DateTime)> moves, DateTime monday, bool Function(DateTime) free) {
  for (final (from, to) in moves) {
    if (runMonday(from) != monday || runMonday(to) != monday || from == to || !free(from) || !free(to)) continue;
    if (!out.containsKey(from)) continue;
    final a = out.remove(from) as T;
    if (out.containsKey(to)) out[from] = out.remove(to) as T;
    out[to] = a;
  }
}

typedef PastDays = ({DateTime until, List<int> days});

List<PastDays> readPastDays(Object? raw, int count) => [
      for (final h in raw is List ? raw : const [])
        if (h is List && h.length == 2 && h[1] is List)
          if ((DateTime.tryParse('${h[0]}'), {for (final d in h[1] as List) if (d is num && d >= 1 && d <= 7) d.toInt()}.toList())
              case (final until?, final days) when days.length == count)
            (until: DateTime(until.year, until.month, until.day), days: days),
    ];

List<Object?> pastDaysJson(List<PastDays> past) => [
      for (final h in past) [dayText(h.until), h.days],
    ];

List<int> daysIn(DateTime monday, List<int> days, List<PastDays> past) =>
    past.where((h) => monday.isBefore(h.until)).firstOrNull?.days ?? days;

List<PastDays> addPastDays(List<PastDays> past, DateTime monday, List<int> days) =>
    past.isNotEmpty && !past.last.until.isBefore(monday) ? past : [...past, (until: monday, days: days)];

List<(DateTime, DateTime)> movesForNewDays(
    {required List<int> was,
    required List<int> now,
    required DateTime monday,
    required List<(DateTime, DateTime)> moves,
    required bool Function(DateTime day) free,
    required bool Function(DateTime was, DateTime now) keep}) {
  Map<DateTime, int> place(List<int> days) => {
        for (final (n, d) in days.indexed)
          if (addDays(monday, d - 1) case final day when free(day)) day: n,
      };
  final before = place(was), after = place(now);
  applyMoves(before, moves, monday, free);
  final out = [for (final m in moves) if (runMonday(m.$1).isBefore(monday)) m];
  for (final MapEntry(key: day, value: slot) in before.entries) {
    final at = after.entries.where((e) => e.value == slot).firstOrNull?.key;
    if (at == null || at == day || !keep(day, at)) continue;
    applyMoves(after, [(at, day)], monday, free);
    out.add((at, day));
  }
  return out;
}

Map<DateTime, bool> readEases(Object? raw) => {
      for (final e in (raw is Map ? raw : const {}).entries)
        if (DateTime.tryParse('${e.key}') case final d?) DateTime(d.year, d.month, d.day): e.value == true,
    };

Map<String, bool> easesJson(Map<DateTime, bool> eases) => {for (final e in eases.entries) dayText(e.key): e.value};

String dayText(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class RunPlan {
  const RunPlan({
    required this.goal,
    required this.days,
    required this.from,
    this.first = 0,
    this.race,
    this.level = 0,
    this.moves = const [],
    this.eases = const {},
    this.skipped = 0,
    this.pastDays = const [],
  });

  final RunGoal goal;
  final List<int> days;
  final DateTime from;
  final int first;
  final DateTime? race;
  final int level;
  final List<(DateTime, DateTime)> moves;
  final Map<DateTime, bool> eases;
  final int skipped;
  final List<PastDays> pastDays;

  static const slots = <int, List<RunKind>>{
    3: [RunKind.quality, RunKind.easy, RunKind.long],
    4: [RunKind.quality, RunKind.easy, RunKind.steady, RunKind.long],
    5: [RunKind.quality, RunKind.easy, RunKind.steady, RunKind.recovery, RunKind.long],
  };

  static const usualDays = <int, List<int>>{
    3: [2, 4, 7],
    4: [2, 3, 5, 7],
    5: [2, 3, 4, 6, 7],
  };

  bool get beginner => goal == RunGoal.first5k;
  int get weeks => goal.weeks;
  int get perWeek => days.length;
  DateTime get monday => runMonday(from);
  List<double> get factors => kRunFactors[goal]!;

  static int _taperOf(RunGoal goal) {
    final all = kRunFactors[goal]!;
    return all.length - 1 - all.lastIndexWhere((f) => f >= .9);
  }

  int get _tail => math.min(_taperOf(goal), weeks - first - skipped - 1);

  List<int> get order => orderOf(first, weeks, skipped, skipped == 0 ? 0 : _tail);

  int get shownWeeks => skipped == 0 ? weeks : order.length;
  int shownWeek(int index) => skipped == 0 ? index + 1 : order.indexOf(index) + 1;

  double factorOf(int index) {
    final f = factors[index.clamp(0, weeks - 1)];
    if (skipped == 0 || index < weeks - _tail) return f;
    return f * [for (final i in order) if (i < weeks - _tail) factors[i]].reduce(math.max);
  }

  int longestIn(int index) => longMinutes(goal, perWeek, factorOf(index));

  RunPlan copyWith(
          {List<int>? days,
          DateTime? from,
          int? first,
          int? level,
          DateTime? Function()? race,
          List<(DateTime, DateTime)>? moves,
          Map<DateTime, bool>? eases,
          int? skipped,
          List<PastDays>? pastDays}) =>
      RunPlan(
      goal: goal,
      days: days ?? this.days,
      from: from ?? this.from,
      first: first ?? this.first,
      level: level ?? this.level,
      moves: moves ?? this.moves,
      eases: eases ?? this.eases,
      skipped: skipped ?? this.skipped,
      pastDays: pastDays ?? this.pastDays,
      race: race == null ? this.race : race());

  RunPlan withDays(List<int> days, DateTime monday, bool Function(DateTime day) sick, bool Function(DateTime was, DateTime now) keep) =>
      copyWith(
          days: days,
          pastDays: this.monday.isBefore(monday) ? addPastDays(pastDays, monday, this.days) : pastDays,
          moves: movesForNewDays(
              was: this.days, now: days, monday: monday, moves: moves, free: (d) => !sick(d) && _open(d), keep: keep));

  bool _open(DateTime d) => !d.isBefore(from) && (race == null || d.isBefore(addDays(race!, -1)));

  static int _safeFirst(RunGoal goal, int perWeek, int first, int longest) {
    final most = math.max(longest * kRunGrowth, goal.baseKm * kSlowMinPerKm);
    final f = kRunFactors[goal]!;
    if (first == f.length - 1) return first;
    var at = 0, top = 0;
    for (var i = 0; i <= first; i++) {
      top = math.max(top, longMinutes(goal, perWeek, f[i]));
      if (i > 0 && top > most) return at;
      if (i == 0 || f[i] >= f[i - 1] - .1) at = i;
    }
    return first;
  }

  static ({PlanStart start, DateTime from, int first, int skipped, DateTime? better}) fitTo(RunGoal goal, DateTime today,
      {DateTime? race, List<int>? days, int? longest}) {
    final monday = runMonday(today);
    if (race == null || goal == RunGoal.first5k) {
      final left = (days ?? usualDays[3]!).where((d) => d >= today.weekday).length;
      final now = goal == RunGoal.first5k || left >= 2;
      return (start: PlanStart.now, from: now ? today : addDays(monday, 7), first: 0, skipped: 0, better: null);
    }
    final have = daysApart(monday, runMonday(race)) ~/ 7 + 1;
    final need = goal.weeks;
    if (have > need) {
      return (start: PlanStart.later, from: addDays(monday, 7 * (have - need)), first: 0, skipped: 0, better: null);
    }
    final late = math.min(need - have, need - 1);
    final first = longest == null ? late : _safeFirst(goal, days?.length ?? 3, late, longest);
    return (
      start: have == need
          ? PlanStart.now
          : have >= goal.minWeeks
              ? PlanStart.late
              : PlanStart.tooShort,
      from: today,
      first: first,
      skipped: late - first,
      better: have >= goal.minWeeks ? null : addDays(race, 7 * (need - have)),
    );
  }

  static int longMinutes(RunGoal goal, int perWeek, double factor) =>
      math.max(easyMinutes(goal, perWeek, factor), _five(kLongPeak[goal]![perWeek - 3] * math.pow(factor, 1.3)));

  static int easyMinutes(RunGoal goal, int perWeek, double factor) =>
      math.max(25, _five(kEasyPeak[goal]![perWeek - 3] * (.35 + .65 * factor)));

  static int _five(num minutes) => (minutes / 5).round() * 5;

  static PlannedRun ladderRun(int level) {
    final l = kRunLadder[level.clamp(0, kRunLadder.length - 1)];
    return PlannedRun(RunKind.walkRun, [
      const RunStep(RunStepKind.warmup, sec: 300),
      for (var i = 1; i <= l.reps; i++) ...[
        RunStep(RunStepKind.work, sec: l.run, rep: i),
        if (i < l.reps) RunStep(RunStepKind.rest, sec: l.walk, rep: i),
      ],
      const RunStep(RunStepKind.cooldown, sec: 300),
    ]);
  }

  static List<RunStep> reps(int n, int push, int easy, {int warm = 600, int cool = 300}) => [
        RunStep(RunStepKind.warmup, sec: warm),
        for (var i = 1; i <= n; i++) ...[
          RunStep(RunStepKind.work, sec: push, rep: i),
          if (i < n) RunStep(RunStepKind.rest, sec: easy, rep: i),
        ],
        RunStep(RunStepKind.cooldown, sec: cool),
      ];

  static PlannedRun flat(RunKind kind, int minutes) =>
      PlannedRun(kind, [RunStep(RunStepKind.rest, sec: minutes * 60)]);

  bool restWeek(int index) => index > 0 && index < weeks - 1 && factors[index] < factors[index - 1] - 0.1;

  PlannedRun runFor(RunKind kind, int index, {bool eased = false}) {
    if (beginner) return ladderRun(index);
    final f = factorOf(index) * (eased ? 0.8 : 1);
    final easy = easyMinutes(goal, perWeek, f);
    final light = eased || restWeek(index);
    final last = index >= weeks - 1;
    return switch (kind) {
      RunKind.long => flat(RunKind.long, longMinutes(goal, perWeek, f)),
      RunKind.recovery => flat(RunKind.recovery, 25),
      RunKind.quality when eased => flat(RunKind.easy, easy),
      RunKind.quality when last => PlannedRun(RunKind.quality, reps(4, 60, 90)),
      RunKind.quality when light => PlannedRun(RunKind.quality, reps(6, 20, 70)),
      RunKind.quality => PlannedRun(
          RunKind.quality,
          switch (index % 3) {
            0 => reps(math.max(5, (10 * f).round()), 60, 90),
            1 => reps(f > .85 ? 3 : 2, goal == RunGoal.tenK || goal == RunGoal.faster5k || f < .7 ? 480 : 600, 120),
            _ => reps(math.max(3, (6 * f).round()), 180, 120),
          }),
      RunKind.steady when light || last => flat(RunKind.easy, easy),
      RunKind.steady => PlannedRun(RunKind.steady, reps(f > .85 ? 3 : 2, 360, 180)),
      _ => flat(RunKind.easy, easy),
    };
  }

  int? weekOn(DateTime monday, bool Function(DateTime day) sick) {
    if (beginner) return level;
    final at = daysApart(this.monday, monday) ~/ 7;
    if (at < 0) return null;
    var place = at;
    if (race == null) {
      for (var w = 0; w < at; w++) {
        if (_sickDays(addDays(this.monday, 7 * w), sick) >= 3) place--;
      }
    }
    return order.elementAtOrNull(place);
  }

  static int _sickDays(DateTime monday, bool Function(DateTime day) sick) =>
      [for (var d = 0; d < 7; d++) if (sick(addDays(monday, d))) d].length;

  List<DatedRun> weekRuns(DateTime monday, bool Function(DateTime day) sick) {
    final index = weekOn(monday, sick);
    if (index == null) return const [];
    final eased = !beginner && race != null && _sickDays(addDays(monday, -7), sick) >= 3 && !monday.isBefore(from);
    final kinds = beginner ? List.filled(days.length, RunKind.walkRun) : slots[days.length]!;
    final out = <DateTime, PlannedRun>{};
    final moved = <DateTime>[];
    for (final (i, weekday) in daysIn(monday, days, pastDays).indexed) {
      final day = addDays(monday, weekday - 1);
      if (day.isBefore(from)) continue;
      if (race != null && !day.isBefore(addDays(race!, -1))) continue;
      if (sick(day)) {
        moved.add(day);
        continue;
      }
      final soon = race != null && daysApart(day, race!) < (kinds[i] == RunKind.long ? 7 : 3);
      out[day] = runFor(soon && !beginner ? RunKind.easy : kinds[i], index, eased: eased);
    }
    for (final day in moved) {
      for (var next = addDays(day, 1); next.isBefore(addDays(monday, 7)); next = addDays(next, 1)) {
        if (sick(next) || out.containsKey(next) || (race != null && !next.isBefore(addDays(race!, -1)))) continue;
        out[next] = runFor(beginner ? RunKind.walkRun : RunKind.easy, index, eased: eased);
        break;
      }
    }
    applyMoves(out, moves, monday, (d) => !sick(d) && _open(d));
    for (final MapEntry(key: day, value: rest) in eases.entries) {
      final run = out[day];
      if (run == null) continue;
      rest ? out.remove(day) : out[day] = lighterRun(run, index);
    }
    if (race != null && runMonday(race!) == monday) out[race!] = const PlannedRun(RunKind.race, []);
    final order = out.keys.toList()..sort();
    return [for (final d in order) (day: d, run: out[d]!)];
  }

  PlannedRun lighterRun(PlannedRun run, int index) => beginner
      ? ladderRun(math.max(0, index - 1))
      : flat(RunKind.easy, math.min(35, math.max(20, _five(run.minutes * .6))));

  DateTime lastWeek(bool Function(DateTime day) sick) {
    var monday = this.monday;
    if (beginner) return monday;
    for (var i = 0; i < 80 && weekOn(addDays(monday, 7), sick) != null; i++) {
      monday = addDays(monday, 7);
    }
    return monday;
  }

  Map<String, dynamic> toJson() => {
        'g': goal.name,
        'd': days,
        's': dayText(from),
        if (first > 0) 'f': first,
        if (race != null) 'r': dayText(race!),
        if (level > 0) 'l': level,
        if (moves.isNotEmpty) 'm': movesJson(moves),
        if (eases.isNotEmpty) 'e': easesJson(eases),
        if (skipped > 0) 'x': skipped,
        if (pastDays.isNotEmpty) 'h': pastDaysJson(pastDays),
      };

  static RunPlan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final goal = RunGoal.values.asNameMap()[raw['g']];
    final from = DateTime.tryParse('${raw['s']}');
    final days = raw['d'] is List
        ? ({for (final d in raw['d'] as List) if (d is num && d >= 1 && d <= 7) d.toInt()}.toList())
        : const <int>[];
    if (goal == null || from == null || !slots.containsKey(days.length)) return null;
    final race = DateTime.tryParse('${raw['r']}');
    int read(String k, int top) => raw[k] is num ? (raw[k] as num).toInt().clamp(0, top) : 0;
    final first = read('f', goal.weeks - 1);
    return RunPlan(
      goal: goal,
      days: days,
      from: DateTime(from.year, from.month, from.day),
      first: first,
      skipped: goal == RunGoal.first5k ? 0 : read('x', goal.weeks - 1 - first),
      pastDays: readPastDays(raw['h'], days.length),
      race: race == null || goal == RunGoal.first5k ? null : DateTime(race.year, race.month, race.day),
      level: read('l', kRunLadder.length - 1),
      moves: readMoves(raw['m']),
      eases: readEases(raw['e']),
    );
  }
}

List<int> orderOf(int first, int weeks, int skipped, int tail) => [
      for (var i = first; i < weeks - skipped - tail; i++) i,
      for (var i = weeks - tail; i < weeks; i++) i,
    ];

List<T?> matchRuns<T>(List<DatedRun> planned, List<({DateTime day, int minutes, T run})> done) {
  final out = List<T?>.filled(planned.length, null);
  final left = [...done]..sort((a, b) => b.minutes.compareTo(a.minutes));
  for (final (i, p) in planned.indexed) {
    final same = left.where((d) => d.day == p.day).firstOrNull;
    if (same == null) continue;
    out[i] = same.run;
    left.removeWhere((d) => d.day == p.day);
  }
  left.sort((a, b) => a.day.compareTo(b.day));
  final taken = {for (final p in planned) p.day};
  for (final d in left) {
    if (taken.contains(d.day)) continue;
    final at = [
      for (var i = 0; i < planned.length; i++)
        if (out[i] == null &&
            planned[i].run.kind != RunKind.race &&
            daysApart(planned[i].day, d.day).abs() == 1 &&
            d.minutes >= planned[i].run.minutes * 0.8)
          i,
    ].firstOrNull;
    if (at != null) out[at] = d.run;
  }
  return out;
}
