import 'dart:math' as math;

typedef LiftSet = ({int reps, double kg});

typedef PastSet = ({int reps, double kg, double? rpe});

class PastLift {
  const PastLift(this.sets, {this.place = 1, this.daysAgo = 0, this.pain = false});

  final List<PastSet> sets;
  final int place;
  final int daysAgo;
  final bool pain;
}

enum AdviceKind { firstUp, allUp, moreReps, same, lighter, back, pain }

enum AdviceFactKind {
  allReps,
  roomLeft,
  notAllReps,
  tryWorked,
  tryAgain,
  tryShort,
  twoTries,
  bigStep,
  noStep,
  sleptLess,
  badNight,
  sleptFine,
  lowEnergy,
  goodEnergy,
  lowMood,
  goodMood,
  feltTired,
  muscleTired,
  muscleRested,
  legsBusy,
  hardRow,
  hardWeek,
  losingFast,
  ateLittle,
  breakLong,
  liftLongAgo,
  later,
  offSick,
  offInjury,
  planSteady,
  painNote,
  habits,
}

enum Unknown { sleep, energy, food, bodyWeight }

typedef AdviceFact = ({AdviceFactKind kind, double a, double b});

AdviceFact _fact(AdviceFactKind kind, [num a = 0, num b = 0]) => (kind: kind, a: a.toDouble(), b: b.toDouble());

const kUsualSleepFallback = 7.0;
const kShortSleepBy = 1.0;
const kVeryShortSleepBy = 2.0;
const kVeryShortSleep = 5.0;
const kUsualSleepNights = 5;
const kBreakDays = 14;
const kLongBreakDays = 28;
const kVeryLongBreakDays = 90;
const kBigStep = 0.10;
const kFewestTryReps = 3;
const kTriesLookBack = 4;
const kTiredMuscle = 0.4;
const kVeryTiredMuscle = 0.2;
const kBusyLegs = 0.4;
const kFastLossPct = 1.0;
const kHardRowDays = 6;

class Readiness {
  const Readiness({
    this.sleep = const [],
    this.lastNight,
    this.usualSleep,
    this.roughNight,
    this.energy,
    this.mood,
    this.feltTired = false,
    this.fromYesterday = false,
    this.muscle,
    this.daysSinceMuscle,
    this.legLoad = 0,
    this.weightPct,
    this.ateShare,
    this.sick = false,
    this.injured = false,
    this.steadyPlan = false,
    this.hardRow = 0,
    this.hardWeek = false,
    this.habits = 0,
  });

  final List<double> sleep;
  final double? lastNight;
  final double? usualSleep;
  final int? roughNight;
  final int? energy;
  final int? mood;
  final bool feltTired;
  final bool fromYesterday;
  final double? muscle;
  final int? daysSinceMuscle;
  final double legLoad;
  final double? weightPct;
  final double? ateShare;
  final bool sick;
  final bool injured;
  final bool steadyPlan;
  final int hardRow;
  final bool hardWeek;
  final int habits;

  int get _dayBack => fromYesterday ? 1 : 0;

  double? get slept => sleep.isEmpty ? null : sleep.reduce((a, b) => a + b) / sleep.length;

  double get sleepNeed => usualSleep ?? kUsualSleepFallback;

  bool get barelySlept => switch (lastNight) { final h? => h < kVeryShortSleep && h <= sleepNeed - kShortSleepBy / 2, _ => false };

  bool get holdsBack => sick || injured || steadyPlan;

  List<Unknown> get unknown => [
        if (sleep.isEmpty) Unknown.sleep,
        if (energy == null && mood == null && !feltTired) Unknown.energy,
        if (ateShare == null) Unknown.food,
        if (weightPct == null) Unknown.bodyWeight,
      ];

  List<({int points, AdviceFact fact})> get tiring {
    final hours = barelySlept ? lastNight : slept;
    final out = <({int points, AdviceFact fact})>[
      if (hours != null && (barelySlept || hours <= sleepNeed - kVeryShortSleepBy || hours < kVeryShortSleep))
        (points: 2, fact: _fact(AdviceFactKind.sleptLess, hours, sleepNeed))
      else if (hours != null && hours <= sleepNeed - kShortSleepBy)
        (points: 1, fact: _fact(AdviceFactKind.sleptLess, hours, sleepNeed))
      else if (roughNight case final q?)
        (points: 1, fact: _fact(AdviceFactKind.badNight, q)),
      if (energy case final e? when e <= 2)
        (points: e == 1 ? 2 : 1, fact: _fact(AdviceFactKind.lowEnergy, e, _dayBack))
      else if (energy == null)
        if (mood case final m? when m <= 2) (points: m == 1 ? 2 : 1, fact: _fact(AdviceFactKind.lowMood, m, _dayBack)),
      if (feltTired && (energy ?? 1) <= 3) (points: 1, fact: _fact(AdviceFactKind.feltTired)),
      if (muscle case final m? when m < kTiredMuscle)
        (points: m < kVeryTiredMuscle ? 2 : 1, fact: _fact(AdviceFactKind.muscleTired, daysSinceMuscle ?? 0)),
      if (legLoad >= kBusyLegs) (points: 1, fact: _fact(AdviceFactKind.legsBusy)),
      if (hardRow >= kHardRowDays)
        (points: 2, fact: _fact(AdviceFactKind.hardRow, hardRow))
      else if (hardWeek)
        (points: 1, fact: _fact(AdviceFactKind.hardWeek)),
      if (habits > 0) (points: habits, fact: _fact(AdviceFactKind.habits)),
      if (weightPct case final p? when p <= -kFastLossPct) (points: 1, fact: _fact(AdviceFactKind.losingFast, -p)),
      if (ateShare case final s? when s < 0.7) (points: 1, fact: _fact(AdviceFactKind.ateLittle, s * 100)),
    ];
    return out..sort((a, b) => b.points.compareTo(a.points));
  }

  List<AdviceFact> get fine => [
        if (slept case final h? when roughNight == null && !barelySlept && h > sleepNeed - kShortSleepBy && h >= kVeryShortSleep)
          _fact(AdviceFactKind.sleptFine, h, sleepNeed),
        if (energy case final e? when e >= 4) _fact(AdviceFactKind.goodEnergy, e, _dayBack),
        if (energy == null)
          if (mood case final m? when m >= 4) _fact(AdviceFactKind.goodMood, m, _dayBack),
        if (muscle case final m? when m >= kTiredMuscle && (daysSinceMuscle ?? 0) > 0)
          _fact(AdviceFactKind.muscleRested, daysSinceMuscle!),
      ];

  List<AdviceFact> get held => [
        if (sick) _fact(AdviceFactKind.offSick),
        if (injured) _fact(AdviceFactKind.offInjury),
        if (steadyPlan) _fact(AdviceFactKind.planSteady),
      ];
}

class LiftSteps {
  const LiftSteps({required this.up, required this.down, required this.near, this.load = _same, this.repsOnly = false});

  final double Function(double kg) up;
  final double Function(double kg) down;
  final double Function(double kg, double share) near;
  final double Function(double kg) load;
  final bool repsOnly;

  static double _same(double kg) => kg;
}

class NextSetAdvice {
  const NextSetAdvice(this.kind, this.sets, {required this.base, this.reason, this.facts = const [], this.unknown = const [], this.fewerReps = false, this.mixed = false});

  final AdviceKind kind;
  final List<LiftSet> sets;
  final double base;
  final AdviceFact? reason;
  final List<AdviceFact> facts;
  final List<Unknown> unknown;
  final bool fewerReps;
  final bool mixed;

  bool get asksMore => const {AdviceKind.firstUp, AdviceKind.allUp, AdviceKind.moreReps}.contains(kind);
}

({int low, int high}) repRangeOf(int best) => switch (best) {
      <= 5 => (low: 3, high: 5),
      <= 8 => (low: 5, high: 8),
      <= 12 => (low: 8, high: 12),
      <= 15 => (low: 10, high: 15),
      <= 20 => (low: 12, high: 20),
      _ => (low: 20, high: 30),
    };

double baseWeightOf(List<PastSet> sets) {
  final count = <double, int>{};
  for (final s in sets) {
    count[s.kg] = (count[s.kg] ?? 0) + 1;
  }
  var best = sets.last.kg;
  for (final s in sets.reversed) {
    if (count[s.kg]! > count[best]!) best = s.kg;
  }
  return best;
}

int expectedReps(List<PastSet> sets, double toKg, double Function(double kg) load) {
  final to = load(toKg);
  if (to <= 0) return 0;
  var top = 0.0;
  for (final s in sets) {
    if (s.reps <= 0) continue;
    final spare = s.rpe == null ? 0.0 : (10 - s.rpe!).clamp(0.0, 4.0);
    top = math.max(top, load(s.kg) * (1 + (s.reps + spare) / 30));
  }
  return (30 * (top / to - 1) + 1e-6).floor();
}

bool _alike(double a, double b) => (a - b).abs() < 0.02;

PastSet? _tryIn(List<PastSet> sets, LiftSteps steps) {
  if (sets.length < 2) return null;
  final base = baseWeightOf(sets);
  if (_alike(sets.first.kg, base) || !_alike(sets.first.kg, steps.up(base))) return null;
  return sets.skip(1).every((s) => _alike(s.kg, base)) ? sets.first : null;
}

NextSetAdvice? adviseNextSets({
  required List<PastLift> past,
  required LiftSteps steps,
  required Readiness ready,
  int? count,
  int? placeNow,
  int? daysSinceAny,
  ({int low, int high})? range,
}) {
  final known = [for (final p in past) if (p.sets.any((s) => s.reps > 0)) p];
  if (known.isEmpty) return null;
  final last = known.first;
  final sets = [for (final s in last.sets) if (s.reps > 0) s];
  final base = baseWeightOf(sets);
  final tried = _tryIn(sets, steps);
  final atBase = [for (final s in sets) if (_alike(s.kg, base)) s];
  final mixed = tried == null && atBase.length < sets.length;
  final wanted = math.max(1, count ?? sets.length);

  var most = 0;
  for (final p in known.take(12)) {
    for (final s in p.sets) {
      most = math.max(most, s.reps);
    }
  }
  final (:low, :high) = range ?? repRangeOf(most);

  List<LiftSet> plan(LiftSet Function(PastSet s, int i) of) =>
      [for (var i = 0; i < wanted; i++) of(sets[math.min(i, sets.length - 1)], i)];
  final again = plan((s, _) => (reps: s.reps, kg: s.kg));

  final tiring = ready.tiring;
  final points = tiring.fold(0, (n, x) => n + x.points);
  final held = ready.held;
  final moved = placeNow == null ? 0 : placeNow - last.place;
  final later = moved >= 2 ? _fact(AdviceFactKind.later, last.place, placeNow!) : null;
  final gap = daysSinceAny ?? last.daysAgo;
  final unknown = ready.unknown;

  NextSetAdvice say(AdviceKind kind, List<LiftSet> sets, AdviceFact? why, List<AdviceFact> facts, {bool fewerReps = false}) => NextSetAdvice(
        kind,
        sets,
        base: base,
        reason: why,
        facts: [
          ?why,
          for (final f in [...held, for (final x in tiring) x.fact, ?later, ...facts, ...ready.fine])
            if (f.kind != why?.kind) f,
        ],
        unknown: unknown,
        fewerReps: fewerReps,
        mixed: mixed,
      );

  int fewer(int reps, double share) => math.max(1, math.min(reps - 1, (reps * share).round()));

  final back = gap >= kBreakDays && last.daysAgo >= kBreakDays;
  final keep = gap >= kVeryLongBreakDays ? 0.7 : (gap >= kLongBreakDays ? 0.8 : 0.9);
  PastSet usual(PastSet s, int i) => tried != null && i == 0 ? atBase.first : s;

  if (last.pain) {
    double less(double kg) {
      if (steps.repsOnly) return kg;
      final to = back ? steps.near(kg, keep) : steps.down(kg);
      return steps.load(to) <= 0 ? kg : to;
    }

    final down = plan((s, i) {
      final from = usual(s, i);
      final kg = less(from.kg);
      return _alike(kg, from.kg) ? (reps: math.max(1, from.reps - 2), kg: from.kg) : (reps: from.reps, kg: kg);
    });
    return say(AdviceKind.pain, down, _fact(AdviceFactKind.painNote), const [], fewerReps: sets.every((s) => _alike(less(s.kg), s.kg)));
  }

  if (back) {
    final why = _fact(AdviceFactKind.breakLong, gap);
    double to(double kg) => steps.repsOnly ? kg : steps.near(kg, keep);
    if (_alike(to(base), base)) {
      return say(AdviceKind.back, plan((s, i) => (reps: fewer(usual(s, i).reps, keep), kg: usual(s, i).kg)), why, const [], fewerReps: true);
    }
    return say(AdviceKind.back, plan((s, i) => (reps: math.min(usual(s, i).reps, high), kg: to(usual(s, i).kg))), why, const []);
  }

  if (points >= 2) {
    final why = tiring.first.fact;
    final down = steps.repsOnly ? base : steps.down(base);
    final drop = steps.repsOnly || steps.load(base) <= 0 ? 1.0 : (steps.load(base) - steps.load(down)).abs() / steps.load(base);
    if (_alike(down, base) || drop > 0.15) {
      return say(AdviceKind.lighter, plan((s, i) => (reps: math.max(1, usual(s, i).reps - 2), kg: usual(s, i).kg)), why, const [],
          fewerReps: true);
    }
    return say(AdviceKind.lighter, plan((s, i) => (reps: usual(s, i).reps, kg: steps.down(usual(s, i).kg))), why, const []);
  }

  if (held.isNotEmpty) return say(AdviceKind.same, again, held.first, const []);
  if (points == 1) return say(AdviceKind.same, again, tiring.first.fact, const []);
  if (later != null) return say(AdviceKind.same, again, later, const []);
  if (last.daysAgo >= kLongBreakDays) {
    return say(AdviceKind.same, again, _fact(AdviceFactKind.liftLongAgo, last.daysAgo), const []);
  }

  final judged = mixed ? sets : atBase;
  final full = judged.every((s) => s.reps >= high);
  final room = !full && judged.every((s) => s.rpe != null && s.reps >= low && s.reps + (10 - s.rpe!) >= high + 1);

  NextSetAdvice moreReps(AdviceFact why, List<AdviceFact> facts, {required int cap}) {
    var left = 2;
    final next = plan((s, i) {
      final kg = mixed || steps.repsOnly ? s.kg : base;
      final from = tried != null && i == 0 && judged.isNotEmpty ? judged.first.reps : s.reps;
      if (from >= cap || left == 0) return (reps: from, kg: kg);
      left--;
      return (reps: from + 1, kg: kg);
    });
    return left == 2 ? say(AdviceKind.same, next, why, facts) : say(AdviceKind.moreReps, next, why, facts);
  }

  final hit = _fact(AdviceFactKind.allReps, high);
  if (steps.repsOnly) {
    return moreReps(full ? hit : _fact(AdviceFactKind.notAllReps, high), const [], cap: math.max(high, most) + 2);
  }
  final proven = tried != null && tried.reps >= low && atBase.every((s) => s.reps >= low);
  if (!full && !room && !proven) return moreReps(_fact(AdviceFactKind.notAllReps, high), const [], cap: high);

  final from = mixed ? sets.first.kg : base;
  final up = steps.up(from);
  final fromLoad = steps.load(from);
  final toLoad = steps.load(up);
  if (_alike(up, from) || toLoad <= fromLoad) return moreReps(_fact(AdviceFactKind.noStep), [hit], cap: high + 8);

  final share = fromLoad <= 0 ? 1.0 : (toLoad - fromLoad) / fromLoad;
  final big = share > kBigStep + 0.005 ? _fact(AdviceFactKind.bigStep, share * 100) : null;

  if (tried != null && proven) {
    final reps = (tried.reps - 1).clamp(low, high);
    return say(AdviceKind.allUp, plan((_, _) => (reps: reps, kg: up)), _fact(AdviceFactKind.tryWorked, tried.kg, tried.reps), const []);
  }

  final tries = <int>[
    for (final p in known.take(kTriesLookBack))
      if (_tryIn(p.sets, steps) case final x? when _alike(baseWeightOf(p.sets), base)) x.reps,
  ];
  var failed = 0;
  for (var i = 0; i < tries.length; i++) {
    if (tries[i] < kFewestTryReps || (i + 1 < tries.length && tries[i] <= tries[i + 1])) failed++;
  }
  if (failed >= 2) return moreReps(_fact(AdviceFactKind.twoTries, up), [?big], cap: high + 8);

  final reps = tried != null ? tried.reps + 1 : math.min(high, expectedReps(judged, up, steps.load));
  if (tried != null && reps < kFewestTryReps) {
    return moreReps(_fact(AdviceFactKind.tryShort, tried.kg, tried.reps), [hit], cap: high + 8);
  }
  if (reps < kFewestTryReps) return moreReps(big ?? _fact(AdviceFactKind.bigStep, share * 100), [hit], cap: high + 8);

  final why = tried != null
      ? _fact(AdviceFactKind.tryAgain, tried.kg, tried.reps)
      : big ?? (full ? hit : _fact(AdviceFactKind.roomLeft));
  return say(
    AdviceKind.firstUp,
    plan((s, i) => i == 0 ? (reps: reps, kg: up) : (reps: mixed ? s.reps : (tried != null ? atBase.first.reps : s.reps), kg: mixed ? s.kg : base)),
    why,
    [if (tried == null) full ? hit : _fact(AdviceFactKind.roomLeft), ?big],
  );
}

NextSetAdvice? easeRule({
  required List<LiftSet> planned,
  required List<LiftSet> last,
  required bool goesUp,
  required LiftSteps steps,
  required Readiness ready,
}) {
  if (planned.isEmpty || last.isEmpty) return null;
  final tiring = ready.tiring;
  final points = tiring.fold(0, (n, x) => n + x.points);
  final held = ready.held;
  if (held.isEmpty && points == 0) return null;
  final base = planned.first.kg;
  final mixed = {for (final s in planned) s.kg}.length > 1;
  final facts = [...held, for (final x in tiring) x.fact, ...ready.fine];
  final why = held.isNotEmpty && points < 2 ? held.first : tiring.first.fact;
  if (goesUp) {
    final sets = [
      for (var i = 0; i < planned.length; i++) last[math.min(i, last.length - 1)],
    ];
    if ([for (var i = 0; i < sets.length; i++) sets[i].reps == planned[i].reps && _alike(sets[i].kg, planned[i].kg)].every((x) => x)) return null;
    return NextSetAdvice(AdviceKind.same, sets, base: baseWeightOf([for (final s in sets) (reps: s.reps, kg: s.kg, rpe: null)]), reason: why, facts: facts, unknown: ready.unknown, mixed: mixed);
  }
  if (points < 2) return null;
  final down = steps.repsOnly ? base : steps.down(base);
  final load = steps.load(base);
  if (steps.repsOnly || _alike(down, base) || load <= 0 || (load - steps.load(down)).abs() / load > 0.15) {
    return NextSetAdvice(AdviceKind.lighter, [for (final s in planned) (reps: math.max(1, s.reps - 2), kg: s.kg)],
        base: base, reason: why, facts: facts, unknown: ready.unknown, mixed: mixed, fewerReps: true);
  }
  return NextSetAdvice(AdviceKind.lighter, [for (final s in planned) (reps: s.reps, kg: steps.down(s.kg))],
      base: base, reason: why, facts: facts, unknown: ready.unknown, mixed: mixed);
}
