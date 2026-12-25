part of 'fit_state.dart';

typedef LiftGoal = ({double target, DateTime? due, int reps, DateTime? at});

typedef GoalSpot = ({double target, int reps});

class RunAim {
  const RunAim(this.km, {this.sec, this.at});

  final double km;
  final int? sec;
  final DateTime? at;

  Map<String, dynamic> toJson() => {'k': km, 's': ?sec, 'a': ?at?.toIso8601String()};

  static RunAim? fromJson(Object? raw) {
    if (raw is! Map || raw['k'] is! num) return null;
    final km = (raw['k'] as num).toDouble();
    if (!km.isFinite || km < 0.4 || km > 300) return null;
    final sec = raw['s'];
    return RunAim(km, sec: sec is num && sec > 30 && sec < 360000 ? sec.toInt() : null, at: DateTime.tryParse('${raw['a']}'));
  }
}

enum AimKind { lift, run, weight }

class GoalView {
  const GoalView(this.kind, {this.id = '', required this.target, this.reps = 1, this.run, this.answer, this.reached, this.resting = false, this.share = 0, this.guessed = false, this.refused = false});

  final AimKind kind;
  final String id;
  final double target;
  final int reps;
  final RunAim? run;
  final GoalDate? answer;
  final DateTime? reached;
  final bool resting;
  final double share;
  final bool guessed;
  final bool refused;

  String get key => kind == AimKind.lift ? id : kind.name;

  double get rank => reached != null ? -1 : resting || refused ? 95 : answer?.rank ?? 99;
}

typedef BeatView = ({DateTime day, BeatLast? stand, ({int n, LoggedSet set})? next});

mixin GoalState on FitCore, StatsState, RunState, WellnessState, NutritionState, EnergyPlanState, TrainingState, WorkoutState, NextSetState {
  static const offerRestDays = 90;
  static const rivalChoices = ['last', 'best', 'off'];

  bool beatLift = true;
  bool beatRun = true;
  String rivalPick = 'last';
  RunAim? runAim;
  DateTime? _offerOff;
  BeatTotal? summaryBeat;

  Map<String, dynamic>? goalsJson() {
    final out = {
      if (!beatLift) 'lift': false,
      if (!beatRun) 'race': false,
      if (rivalPick != 'last') 'rival': rivalPick,
      'run': ?runAim?.toJson(),
      'offerOff': ?_offerOff?.toIso8601String(),
    };
    return out.isEmpty ? null : out;
  }

  void loadGoals(Object? raw) {
    final j = raw is Map ? raw : const {};
    beatLift = j['lift'] != false;
    beatRun = j['race'] != false;
    rivalPick = rivalChoices.contains(j['rival']) ? j['rival'] as String : 'last';
    runAim = RunAim.fromJson(j['run']);
    _offerOff = DateTime.tryParse('${j['offerOff']}');
    summaryBeat = null;
  }

  void _goalsSaved() {
    _persist();
    notifyListeners();
  }

  void toggleBeatLift() {
    beatLift = !beatLift;
    _goalsSaved();
  }

  void toggleBeatRun() {
    beatRun = !beatRun;
    _goalsSaved();
  }

  void pickRival(String choice) {
    if (!rivalChoices.contains(choice)) return;
    rivalPick = choice;
    _goalsSaved();
  }

  void setRunAim(RunAim? aim) {
    runAim = aim;
    _goalsSaved();
  }

  void hideGoalOffer() {
    _offerOff = todayDate();
    _goalsSaved();
  }

  double liftNeed(String id, double kg, int reps) {
    if (goalKind(id) == PrKind.reps) return kg;
    return loadOf(id, kg, DateTime.now()) * (reps <= 1 ? 1 : 1 + reps / 30);
  }

  List<DayValue> _liftDays(String id, int reps) => _remember(('goalDays', id, reps), () {
        final byReps = goalKind(id) == PrKind.reps;
        final cap = math.max(12, reps + 3);
        double score(LoggedSet s, DateTime day) {
          if (byReps) return s.reps.toDouble();
          final load = loadOf(id, s.weight, day);
          return s.weight > 0 ? load * s.oneRm / s.weight : load * (1 + s.reps / 30);
        }

        List<DayValue> read(bool all) => [
              for (final h in progressHistory(id).reversed)
                if ([
                  for (final s in h.ex.workingSets)
                    for (final p in s.pieces)
                      if (p.reps > 0 && (byReps || all || p.reps <= cap)) score(p, h.date),
                ] case final list when list.isNotEmpty)
                  (day: dayOf(h.date), value: list.reduce(math.max)),
            ];
        final fair = read(false);
        return fair.length >= kGoalFewestDays ? fair : read(true);
      }, todayDate());

  bool _meets(String id, LoggedSet s, double kg, int reps) {
    if (goalKind(id) == PrKind.reps) return s.reps >= kg;
    if (reps == 0) return s.pieces.any((p) => p.oneRm >= kg - 0.05);
    return s.pieces.any((p) => p.weight >= kg - 0.05 && p.reps >= reps);
  }

  DateTime? liftReached(String id, double kg, int reps, {DateTime? since}) {
    final from = since == null ? null : dayOf(since);
    for (final h in exerciseHistory(id).reversed) {
      if (from != null && dayOf(h.date).isBefore(from)) continue;
      if (h.ex.workingSets.any((s) => _meets(id, s, kg, reps))) return h.date;
    }
    return null;
  }

  bool _resting(String muscle) => readinessFor(muscle).holdsBack;

  GoalView liftView(String id, {double? target, int? reps, DateTime? since}) {
    final goal = exerciseGoals[id];
    final kg = target ?? goal?.target ?? 0;
    final r = reps ?? goal?.reps ?? 1;
    final need = liftNeed(id, kg, r);
    final reached = target != null ? null : liftReached(id, kg, r, since: goal?.at);
    final answer = goalDateFor(days: _liftDays(id, r), target: need, today: todayDate(), rules: GoalRules.lift);
    return GoalView(
      AimKind.lift,
      id: id,
      target: kg,
      reps: r,
      answer: answer,
      reached: reached,
      resting: painLately(id) || _resting(exerciseById(id)?.primary ?? ''),
      share: need <= 0 ? 0 : (answer.level / need).clamp(0.0, 1.0),
    );
  }

  List<LoggedSession> get _goalRuns => [for (final s in plainRuns) if (!s.deload && runSecOf(s) > 0 && runKmOf(s) > 0) s];

  ({double sec, bool near})? _runTimeAt(LoggedSession s, double meters) {
    double? best;
    var near = false;
    void take(double m, double sec) {
      if (m < math.max(800, meters * 0.5) || m > meters * 2.5 || sec < m * 0.12) return;
      final guess = sec * math.pow(meters / m, 1.06);
      if (best == null || guess < best!) {
        best = guess;
        near = m >= meters * 0.95;
      }
    }

    take(runKmOf(s) * 1000, runSecOf(s).toDouble());
    for (final MapEntry(key: m, value: sec) in effortsOf(s).entries) {
      final e = effortIn(s, m);
      if (e != null && !e.check) take(effortLength(m), sec);
    }
    return best == null ? null : (sec: best!, near: near);
  }

  List<({DateTime day, double value, bool near})> _runDays(RunAim aim) => _remember(('goalRuns', aim.km, aim.sec == null), () => [
        for (final s in _goalRuns)
          if (aim.sec == null)
            (day: s.dayKey, value: runKmOf(s), near: true)
          else if (_runTimeAt(s, aim.km * 1000) case final at?)
            (day: s.dayKey, value: at.sec, near: at.near),
      ]);

  DateTime? _runReached(RunAim aim) {
    final from = aim.at == null ? null : dayOf(aim.at!);
    for (final s in _goalRuns) {
      if (from != null && s.dayKey.isBefore(from)) continue;
      final km = runKmOf(s);
      if (km < aim.km * 0.995) continue;
      final sec = aim.sec;
      if (sec == null) return s.date;
      final effort = [
        for (final MapEntry(key: m, value: t) in effortsOf(s).entries)
          if ((effortLength(m) - aim.km * 1000).abs() < 5 && !(effortIn(s, m)?.check ?? true)) t,
      ];
      if (effort.any((t) => t <= sec) || runSecOf(s) * aim.km / km <= sec) return s.date;
    }
    return null;
  }

  GoalView? runView([RunAim? wish]) {
    final aim = wish ?? runAim;
    if (aim == null) return null;
    final days = _runDays(aim);
    final target = aim.sec?.toDouble() ?? aim.km;
    final answer = goalDateFor(
      days: [for (final d in days) (day: d.day, value: d.value)],
      target: target,
      today: todayDate(),
      rules: aim.sec == null ? GoalRules.runFar : GoalRules.runTime,
    );
    final from = shiftDays(todayDate(), -56);
    return GoalView(
      AimKind.run,
      target: target,
      run: aim,
      answer: answer,
      reached: wish == null ? _runReached(aim) : null,
      resting: painLately('outdoor-run') || _resting('quads'),
      share: answer.level <= 0 ? 0 : (aim.sec == null ? answer.level / target : target / answer.level).clamp(0.0, 1.0),
      guessed: aim.sec != null && days.isNotEmpty && !days.any((d) => d.near && !d.day.isBefore(from)),
    );
  }

  bool get weightAimAllowed =>
      showWeight &&
      showFoodGoals &&
      !lacks('weight') &&
      !lacks('age') &&
      profile.age >= EnergyInput.adultAge &&
      !(energyPlan?.habits ?? false) &&
      !(planSafety?.has(HealthFact.pregnant) ?? false) &&
      !(planSafety?.has(HealthFact.eating) ?? false);

  double? get lowestWeightAim => profile.heightCm > 0 && !lacks('height') ? EnergyInput.lowestTarget(profile.heightCm) : null;

  bool weightAimSafe(double kg) {
    final now = _nutritionWeight, low = lowestWeightAim;
    if (!bodyWeightOk(kg)) return false;
    if (kg >= now) return true;
    return low != null && kg >= low && mayCutCalories;
  }

  double _weightSpeed(double target) {
    final input = planInput();
    if (target >= _nutritionWeight) return 0.005;
    final medical = const [HealthFact.diabetes, HealthFact.kidney, HealthFact.heart].any((f) => planSafety?.has(f) ?? false);
    if (input.bmi < 20 || medical) return 0.0025;
    if (input.age >= EnergyInput.olderAge) return 0.005;
    return input.bmi >= 30 ? 0.01 : 0.0075;
  }

  GoalView? weightView([double? wish]) {
    final target = wish ?? weightGoalKg;
    if (target <= 0 || bodyweight.isEmpty || !weightAimAllowed) return null;
    final sorted = [...bodyweight]..sort((a, b) => a.date.compareTo(b.date));
    final last = sorted.last;
    final near = [for (final b in sorted) if (daysBetween(dayOf(b.date), dayOf(last.date)) < 7) b.kg];
    final now = middleOf(near);
    final aim = wish == null ? effectiveWeightAim : '';
    final there = wish == null && switch (aim) {
      'lose' => now <= target + 0.05,
      'gain' => now >= target - 0.05,
      _ => (now - target).abs() <= target * 0.01,
    };
    final first = sorted.first.kg;
    final way = (first - target).abs();
    if (!there && !weightAimSafe(target)) return GoalView(AimKind.weight, target: target, refused: true);
    return GoalView(
      AimKind.weight,
      target: target,
      reached: there ? last.date : null,
      answer: goalDateFor(
        days: [for (final b in sorted) (day: dayOf(b.date), value: b.kg)],
        target: target,
        today: todayDate(),
        rules: GoalRules(up: target >= now, fastest: _weightSpeed(target), oddShare: 0.04, middle: true, warnsFast: true),
      ),
      share: way < 0.1 ? 1 : (1 - (now - target).abs() / way).clamp(0.0, 1.0),
    );
  }

  void clearGoal(GoalView g) {
    switch (g.kind) {
      case AimKind.lift:
        clearExerciseGoal(g.id);
      case AimKind.run:
        setRunAim(null);
      case AimKind.weight:
        setWeightGoal(0);
    }
  }

  void holdWeight() {
    weightGoalKg = 0;
    setWeightAim('hold');
  }

  List<GoalView> get goalViews => _remember('goalViews', () {
        final all = [
          for (final id in exerciseGoals.keys)
            if (goalFits(id) && exerciseById(id) != null) liftView(id),
          ?runView(),
          ?weightView(),
        ];
        final seat = {for (final (i, g) in all.indexed) g.key: i};
        return all..sort((a, b) {
            final by = a.rank.compareTo(b.rank);
            return by != 0 ? by : seat[a.key]!.compareTo(seat[b.key]!);
          });
      }, (todayDate(), planSafety));

  List<GoalView> goalsReachedIn(LoggedSession s) => [
        for (final g in goalViews)
          if (g.kind != AimKind.weight && g.reached != null && g.reached!.isAtSameMomentAs(s.date)) g,
      ];

  GoalSpot? liftSpot(String id) {
    if (!goalFits(id)) return null;
    final from = shiftDays(todayDate(), -42);
    final sets = [
      for (final h in progressHistory(id))
        if (!dayOf(h.date).isBefore(from))
          for (final s in h.ex.workingSets) ...s.pieces.where((p) => p.reps > 0),
    ];
    if (sets.isEmpty) return null;
    if (goalKind(id) == PrKind.reps) {
      final best = sets.map((s) => s.reps).reduce(math.max);
      return (target: best + math.max(2.0, (best * 0.15).ceilToDouble()), reps: 1);
    }
    final fair = [for (final s in sets) if (s.weight > 0 && s.reps <= 12) s];
    final pool = fair.isEmpty ? [for (final s in sets) if (s.weight > 0) s] : fair;
    if (pool.isEmpty) return null;
    final top = pool.reduce((a, b) => b.oneRm > a.oneRm ? b : a);
    final steps = stepsFor(id);
    final kg = <double>[];
    for (var at = top.weight; kg.length < 8;) {
      final next = steps.up(at);
      if (next <= at + 0.001) break;
      kg.add(at = next);
    }
    if (kg.isEmpty) return null;
    final least = kg.firstWhere((w) => w >= top.weight * 1.04, orElse: () => kg.first);
    final round = [for (final w in kg) if (w >= least && w <= top.weight * 1.1 && toShownFor(id, w).round() % 10 == 0 && (toShownFor(id, w) % 1).abs() < 0.01) w];
    return (target: round.firstOrNull ?? least, reps: top.reps);
  }

  static const runMarks = [1.0, 3.0, 5.0, 10.0, kHalfMeters / 1000, kMarathonMeters / 1000];

  RunAim? get runSpot {
    final from = shiftDays(todayDate(), -42);
    final runs = [for (final s in _goalRuns) if (!s.dayKey.isBefore(from)) s];
    if (runs.isEmpty) return null;
    final longest = runs.map(runKmOf).reduce(math.max);
    final next = [2.0, 3.0, 5.0].where((k) => k > longest * 1.02).firstOrNull;
    if (longest < 4.9 && next != null) return RunAim(next);
    final km = runMarks.where((k) => k <= longest * 1.02).last;
    return RunAim(km, sec: runSecSpot(km));
  }

  int? runSecSpot(double km) {
    final from = shiftDays(todayDate(), -42);
    final times = [for (final d in _runDays(RunAim(km, sec: 1))) if (!d.day.isBefore(from)) d.value];
    if (times.isEmpty) return null;
    final now = times.reduce(math.min);
    final step = now < 900 ? 15 : now < 5400 ? 60 : 300;
    return ((now * 0.985) / step).floor() * step;
  }

  double get weightSpot {
    final now = _nutritionWeight;
    final aim = effectiveWeightAim;
    final step = aim == 'gain' ? 1.02 : 0.97;
    final to = fromDisplayWeight((toDisplayWeight(now * step) * 2).round() / 2);
    return weightAimSafe(to) ? to : now;
  }

  GoalView? get goalOffer => _remember('goalOffer', () {
        final off = _offerOff;
        final today = todayDate();
        if (off != null && daysBetween(off, today) < offerRestDays) return null;
        if (goalViews.isNotEmpty || planSafety?.has(HealthFact.pregnant) == true) return null;
        for (final e in [...trackedExercises]..sort((a, b) => b.sessions.compareTo(a.sessions))) {
          if (!goalFits(e.id) || !countsForMuscles(e.id)) continue;
          final spot = liftSpot(e.id);
          if (spot == null) continue;
          final v = liftView(e.id, target: spot.target, reps: spot.reps);
          if (!v.resting && v.answer?.answer == GoalAnswer.range) return v;
        }
        final aim = runSpot;
        final v = aim == null ? null : runView(aim);
        return v != null && !v.resting && v.answer?.answer == GoalAnswer.range ? v : null;
      }, (todayDate(), planSafety));

  int _perWeek(Iterable<DateTime> days) {
    final from = shiftDays(todayDate(), -28);
    return {for (final d in days) if (!dayOf(d).isBefore(from)) dayOf(d)}.length;
  }

  bool trainsOften(GoalView g) => g.kind == AimKind.run
      ? _perWeek([for (final s in _goalRuns) s.dayKey]) >= 8
      : _perWeek([for (final h in exerciseHistory(g.id)) h.date]) >= 6;

  List<LoggedSet> _plainSets(Iterable<LoggedSet> sets) {
    final work = [for (final s in sets) if (s.counts) s];
    final plain = [for (final s in work) if (s.kind == SetKind.normal || s.kind == SetKind.failure) s];
    return plain.isEmpty ? work : plain;
  }

  ({DateTime day, List<LoggedSet> sets})? _lastTime(SessionExercise e) {
    final nth = nthInSession(e);
    final sets = lastSetsFor(e.id, nth);
    for (final h in progressHistory(e.id)) {
      if (identical(h.ex.sets, sets)) {
        final whole = sessions.where((s) => s.exercises.any((x) => identical(x, h.ex))).firstOrNull;
        return (day: whole?.dayKey ?? h.date, sets: _plainSets(sets));
      }
    }
    return null;
  }

  bool _easyDay(int exIdx) {
    final e = session!.exercises[exIdx];
    if (holdsMore(exIdx)) return true;
    return modeOf(e.id).isNotEmpty && readinessFor(e.primary, energyNow: session!.energy).tiring.isNotEmpty;
  }

  int _fairSign(String id, LoggedSet now, LoggedSet then) {
    final by = compareSets(id, now, then) ?? 0;
    if (by == 0 || (now.weight - then.weight).abs() < 0.25 || now.reps <= 0 || then.reps <= 0) return by;
    double score(LoggedSet s) => loadOf(id, s.weight, DateTime.now()) * (1 + s.reps / 30);
    final a = score(now), b = score(then);
    return b > 0 && (a / b - 1).abs() < 0.04 ? 0 : by;
  }

  BeatLast? _standOf(SessionExercise e, List<LoggedSet> then) {
    final now = _plainSets([for (final s in e.sets) if (s.done) s.logged]);
    final help = isAssisted(e.id);
    BeatSet read(LoggedSet s, int sign) =>
        (reps: s.sided ? s.left! + s.right! : s.reps, kg: help ? -s.weight : s.weight, sec: s.reps > 0 ? 0 : s.sec ?? 0, sign: sign);
    final n = math.min(now.length, then.length);
    for (var i = 0; i < n; i++) {
      if (now[i].sided != then[i].sided) return null;
    }
    return beatLast(
      [for (var i = 0; i < n; i++) read(now[i].main, _fairSign(e.id, now[i].main, then[i].main))],
      [for (var i = 0; i < n; i++) read(then[i].main, 0)],
    );
  }

  BeatView? beatFor(int exIdx) {
    final s = session;
    final e = s?.exercises.elementAtOrNull(exIdx);
    if (s == null || e == null || !beatLift || s.manual || s.complete || s.deload || isCardio(e.id)) return null;
    final last = _lastTime(e);
    if (last == null || last.sets.isEmpty || _easyDay(exIdx)) return null;
    final done = _plainSets([for (final x in e.sets) if (x.done) x.logged]).length;
    return (
      day: last.day,
      stand: _standOf(e, last.sets),
      next: e.hasUndone && done < last.sets.length ? (n: done + 1, set: last.sets[done]) : null,
    );
  }

  BeatTotal? get beatTotal {
    final n = session?.exercises.length ?? 0;
    return BeatTotal.of([for (var i = 0; i < n; i++) ?beatFor(i)?.stand]);
  }

  double? get fairRaceDelta {
    final delta = raceDelta;
    if (!beatLift || delta == null) return delta;
    final all = session?.exercises ?? const <SessionExercise>[];
    for (final (i, e) in all.indexed) {
      if (e.sets.any((s) => s.done) && _easyDay(i)) return null;
    }
    final sign = beatTotal?.sign;
    return sign == null || sign * delta < 0 || sign == 0 && delta.abs() >= 0.005 ? null : delta;
  }

  @override
  void finishSession({bool atLastSet = false}) {
    summaryBeat = beatTotal;
    super.finishSession(atLastSet: atLastSet);
  }

  bool get _easyRunDay {
    final r = readinessFor('quads');
    return r.holdsBack || r.tiring.isNotEmpty;
  }

  ({double meters, int sec})? _ran(LoggedSession s, String id) {
    var km = 0.0, sec = 0;
    for (final e in s.exercises) {
      if (e.id != id) continue;
      for (final x in e.sets) {
        km += x.km ?? 0;
        sec += x.sec ?? 0;
      }
    }
    final m = km * 1000;
    return m < kRivalLeastMeters || sec < m * 0.12 ? null : (meters: m, sec: sec);
  }

  ({RunRival last, RunRival? best})? rivalsFor(String activityId) {
    if (!beatRun || activityId == 'outdoor-hike' || painLately(activityId) || _easyRunDay) return null;
    if (activityId == 'outdoor-run' && followsRunPlan) return null;
    return _remember(('rivals', activityId), () {
      final today = todayDate();
      final runs = [
        for (final s in sessions.reversed)
          if (daysBetween(s.dayKey, today) <= kRivalBestDays)
            if (_ran(s, activityId) case final r?) (s: s, r: r),
      ];
      final last = runs.where((x) => daysBetween(x.s.dayKey, today) <= kRivalLastDays).firstOrNull;
      if (last == null) return null;
      final near = [for (final x in runs) if ((x.r.meters / last.r.meters - 1).abs() <= kRivalNear) x];
      final top = near.reduce((a, b) => b.r.sec / b.r.meters < a.r.sec / a.r.meters ? b : a);
      RunRival make(({LoggedSession s, ({double meters, int sec}) r}) x, bool best) =>
          RunRival.of(x.s.dayKey, x.r.meters, x.r.sec, x.s.route, best: best);
      return (last: make(last, false), best: identical(top.s, last.s) ? null : make(top, true));
    }, todayDate());
  }

  RunRival? rivalFor(String activityId) {
    final all = rivalsFor(activityId);
    return switch (rivalPick) {
      'off' => null,
      'best' => all?.best ?? all?.last,
      _ => all?.last,
    };
  }
}
