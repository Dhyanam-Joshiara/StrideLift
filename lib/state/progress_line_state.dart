part of 'fit_state.dart';

typedef NewestRecord = ({LoggedSession session, LoggedExercise? exercise, LoggedSet? set, int meters});

mixin ProgressLineState on GoalState, StatsState, RunState, NutritionState {
  static const _moving = ['outdoor-run', 'outdoor-walk', 'outdoor-hike', 'outdoor-cycling'];

  Iterable<LoggedSession> _since(DateTime day) => sessions.reversed.where((s) => !s.dayKey.isBefore(day));

  double? _secOver(LoggedSession s, int meters) {
    if (s.run?.laps.isNotEmpty ?? false) return null;
    final timed = effortIn(s, meters);
    if (timed != null) return timed.check ? null : timed.sec;
    if (s.route != null || effortLeftOut(s, meters)) return null;
    final far = runKmOf(s) * 1000, length = effortLength(meters), sec = runSecOf(s);
    return far < length * 0.98 || far > length * 1.15 || sec <= 0 || !effortPossible(meters, sec * length / far) ? null : sec * length / far;
  }

  LineSeries _best(LineWhat what, Iterable<LoggedSession> from, double? Function(LoggedSession s) score,
      {String id = '', int meters = 0, bool reps = false}) {
    final today = todayDate();
    final scored = [for (final s in from) if (score(s) case final v?) (s: s, v: v)];
    final monthly = wantsMonths([for (final x in scored) x.s.dayKey], today);
    final spans = monthly ? monthSpans(today) : weekSpans(today);
    final low = what == LineWhat.distance;
    final values = <double?>[], sources = <LoggedSession?>[];
    for (final span in spans) {
      ({LoggedSession s, double v})? top;
      for (final x in scored) {
        if (span.has(x.s.dayKey) && (top == null || (low ? x.v < top.v : x.v > top.v))) top = x;
      }
      values.add(top?.v);
      sources.add(top?.s);
    }
    return LineSeries(what,
        id: id, meters: meters, reps: reps, monthly: monthly, ends: [for (final s in spans) s.to], values: values, sources: sources);
  }

  LineSeries _sum(LineWhat what, List<LineSpan> spans, Iterable<LoggedSession> from, double Function(LoggedSession s) amount,
      {String id = '', required bool monthly}) {
    final all = [for (final s in from) if (amount(s) case final v when v > 0) (day: s.dayKey, v: v)];
    final first = all.isEmpty ? todayDate() : all.map((x) => x.day).reduce((a, b) => a.isBefore(b) ? a : b);
    return LineSeries(what, id: id, monthly: monthly, ends: [for (final s in spans) s.to], values: [
      for (final span in spans)
        span.to.isBefore(first) ? null : all.fold<double>(0, (a, x) => span.has(x.day) ? a + x.v : a),
    ]);
  }

  int? get _usualDistance {
    final near = shiftDays(todayDate(), -90), far = shiftDays(todayDate(), -183);
    final often = <int, int>{}, ever = <int, int>{};
    for (final s in _since(far)) {
      if (!isRunSession(s)) continue;
      for (final m in kEffortMeters) {
        if (m < 1000 || _secOver(s, m) == null) continue;
        ever[m] = (ever[m] ?? 0) + 1;
        if (!s.dayKey.isBefore(near)) often[m] = (often[m] ?? 0) + 1;
      }
    }
    final three = [for (final e in often.entries) if (e.value >= 3) e.key];
    if (three.isNotEmpty) return three.reduce(math.max);
    if (ever.isEmpty) return null;
    final most = ever.values.reduce(math.max);
    return [for (final e in ever.entries) if (e.value == most) e.key].reduce(math.max);
  }

  String? get _mainLift {
    final count = <String, int>{};
    for (final from in [shiftDays(todayDate(), -90), shiftDays(todayDate(), -183)]) {
      for (final s in _since(from)) {
        for (final id in {for (final e in s.exercises) if (countsForMuscles(e.id) && !isAssisted(e.id)) e.id}) {
          count[id] = (count[id] ?? 0) + 1;
        }
      }
      if (count.isNotEmpty) break;
    }
    if (count.isEmpty) return null;
    final heavy = {for (final e in count.entries) if (goalKind(e.key) == PrKind.weight) e.key: e.value};
    final pool = heavy.isEmpty ? {for (final e in count.entries) if (goalKind(e.key) == PrKind.reps) e.key: e.value} : heavy;
    if (pool.isEmpty) return null;
    return pool.entries.reduce((a, b) => b.value > a.value ? b : a).key;
  }

  double? _liftOf(LoggedSession s, String id, bool reps) {
    if (s.deload) return null;
    var top = 0.0;
    for (final e in s.exercises) {
      if (e.id != id) continue;
      for (final x in e.workingSets) {
        top = math.max(top, reps ? x.reps.toDouble() : liftScore(id, x));
      }
    }
    return top <= 0 ? null : reps ? top : maxOf(id, top);
  }

  List<LineSeries> get progressSeries => _remember('progressSeries', () {
        final today = todayDate();
        final recent = _since(shiftDays(today, -200)).toList();
        final far = _usualDistance;
        final by = <String, int>{};
        for (final s in recent) {
          for (final e in s.exercises) {
            final id = e.id == 'running' ? 'outdoor-run' : e.id;
            if (_moving.contains(id) && e.sets.any((x) => (x.km ?? 0) > 0)) by[id] = (by[id] ?? 0) + 1;
          }
        }
        final moves = by.isEmpty
            ? null
            : by.containsKey('outdoor-run')
                ? 'outdoor-run'
                : by.entries.reduce((a, b) => b.value > a.value ? b : a).key;
        double kmOf(LoggedSession s) => s.exercises
            .where((e) => e.id == moves || moves == 'outdoor-run' && e.id == 'running')
            .fold(0.0, (a, e) => a + e.sets.fold(0.0, (b, x) => b + (x.km ?? 0)));
        final lift = _mainLift;
        final reps = lift != null && goalKind(lift) == PrKind.reps;
        final lifted = _sum(LineWhat.lifted, thirtyDaySpans(today), recent, (s) => s.volume, monthly: true);
        final running = [
          if (far != null)
            _best(LineWhat.distance, [for (final s in recent) if (isRunSession(s)) s], (s) => _secOver(s, far), meters: far),
          if (moves != null) _sum(LineWhat.week, weekSpans(today), recent, kmOf, id: moves, monthly: false),
        ].where((s) => s.known > 0).toList();
        final lifting = [
          if (lift != null) _best(LineWhat.lift, recent, (s) => _liftOf(s, lift, reps), id: lift, reps: reps),
          if (lifted.values.nonNulls.any((v) => v > 0)) lifted,
        ].where((s) => s.known > 0).toList();
        final runs = recent.any((s) => isRunSession(s) && !s.dayKey.isBefore(shiftDays(today, -90)));
        return runs || lifting.isEmpty ? [...running, ...lifting] : [...lifting, ...running];
      }, todayDate());

  int get daysTrainedLately => {for (final s in _since(shiftDays(todayDate(), -29))) s.dayKey}.length;

  int get foodDaysLately => !nutritionBeta
      ? 0
      : [for (var i = 0; i < 14; i++) if (entriesOn(shiftDays(todayDate(), -i)).isNotEmpty) i].length;

  LineNews progressNews(LineSeries? shown) => lineNews(
      series: progressSeries, shown: shown, daysTrained: daysTrainedLately, workouts: sessions.length, foodDays: foodDaysLately);

  NewestRecord? get newestRecord => _remember('newestRecord', () {
        final from = shiftDays(todayDate(), -60);
        final sets = recordSets;
        final repeated = <String>{}, seen = <String>{};
        for (final s in sessions) {
          for (final e in s.exercises) {
            if (!seen.add(e.id)) repeated.add(e.id);
          }
        }
        for (final s in _since(from)) {
          if (isRunSession(s)) {
            for (final m in (effortsOf(s).keys.toList()..sort()).reversed) {
              final mine = effortIn(s, m), best = runBest(m), other = runBest(m, except: s);
              if (mine != null && !mine.check && other != null && best?.session == s) {
                return (session: s, exercise: null, set: null, meters: m);
              }
            }
          }
          for (final e in s.exercises) {
            if (!repeated.contains(e.id) || !countsForMuscles(e.id)) continue;
            final top = [for (final x in e.workingSets) if (sets.contains(x)) x];
            if (top.isNotEmpty) return (session: s, exercise: e, set: top.last, meters: 0);
          }
        }
        return null;
      }, todayDate());

  double? goalOnLine(LineSeries s) {
    if (s.what == LineWhat.distance) {
      final aim = runAim;
      return aim?.sec == null || (aim!.km * 1000 - effortLength(s.meters)).abs() > 150 ? null : aim.sec!.toDouble();
    }
    if (s.what != LineWhat.lift) return null;
    final g = exerciseGoals[s.id];
    if (g == null) return null;
    final need = liftNeed(s.id, g.target, g.reps);
    return s.reps || g.reps <= 1 ? need : maxOf(s.id, need);
  }
}
