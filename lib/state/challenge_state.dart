part of 'fit_state.dart';

mixin ChallengeState on FitCore, SplitState, SettingsState, StatsState, StepsState, WellnessState, NutritionState {
  MonthPlan? monthPlan;
  final List<OwnChallenge> ownChallenges = [];
  final List<OwnChallenge> pastChallenges = [];
  final Set<String> goldMonths = {};
  String challengeHidden = '';
  int _challengeSeq = 0;

  void goChallenges() => pushRoute('challenges');

  String _monthId(DateTime m) => '${m.year}-${m.month}';

  DateTime get _thisMonth => DateTime(todayDate().year, todayDate().month);

  void loadChallenges(Object? raw) {
    final j = raw is Map ? raw : const {};
    List<OwnChallenge> list(String key) =>
        [for (final e in j[key] is List ? j[key] as List : const []) ?OwnChallenge.fromJson(e)];
    monthPlan = MonthPlan.fromJson(j['plan']);
    ownChallenges
      ..clear()
      ..addAll(list('own'));
    pastChallenges
      ..clear()
      ..addAll(list('past'));
    goldMonths
      ..clear()
      ..addAll((j['gold'] is List ? j['gold'] as List : const []).whereType<String>());
    challengeHidden = j['hide'] is String ? j['hide'] as String : '';
  }

  Map<String, dynamic> challengesJson() => {
        if (monthPlan != null) 'plan': monthPlan!.toJson(),
        if (ownChallenges.isNotEmpty) 'own': [for (final c in ownChallenges) c.toJson()],
        if (pastChallenges.isNotEmpty) 'past': [for (final c in pastChallenges) c.toJson()],
        if (goldMonths.isNotEmpty) 'gold': goldMonths.toList(),
        if (challengeHidden.isNotEmpty) 'hide': challengeHidden,
      };

  List<LoggedSession> _sessionsBetween(DateTime from, DateTime to) =>
      [for (final s in sessions) if (!s.dayKey.isBefore(from) && s.dayKey.isBefore(to)) s];

  int recordsBetween(DateTime from, DateTime to) {
    final kinds = {for (final r in personalRecords) r.id: r.kind};
    final best = <String, double>{};
    var n = 0;
    for (final s in [...sessions]..sort((a, b) => a.date.compareTo(b.date))) {
      for (final e in s.exercises) {
        final kind = kinds[e.id];
        if (kind == null || !baseEntry(e)) continue;
        var top = 0.0;
        for (final x in e.workingSets) {
          top = math.max(top, kind == PrKind.weight ? liftScore(e.id, x) : kind.score(x));
        }
        final before = best[e.id];
        if (top <= 0) continue;
        if (before != null && top > before && !s.dayKey.isBefore(from) && s.dayKey.isBefore(to)) n++;
        if (before == null || top > before) best[e.id] = top;
      }
    }
    return n;
  }

  Iterable<LoggedExercise> _liftedIn(Iterable<LoggedSession> list) => [
        for (final s in list)
          for (final e in s.exercises)
            if (!kLoggableSports.contains(e.id) && e.workingSets.isNotEmpty) e,
      ];

  Set<String> _sportsIn(Iterable<LoggedSession> list) => {
        for (final s in list)
          for (final e in s.exercises)
            if (kLoggableSports.contains(e.id)) e.id,
      };

  Set<String> _muscleGroupsIn(Iterable<LoggedSession> list) =>
      {for (final e in _liftedIn(list)) if (countsForMuscles(e.id)) muscleGroup(e.primary)};

  List<DateTime> _monthWeeks(DateTime month) {
    final end = DateTime(month.year, month.month + 1);
    return [
      for (var w = weekStartOf(month); w.isBefore(end); w = shiftDays(w, 7))
        if ([for (var i = 0; i < 7; i++) shiftDays(w, i)].where((d) => d.month == month.month).length >= 4) w,
    ];
  }

  int _weeksTrained(DateTime month) {
    final days = {..._byDay.keys, ..._checkinDays}.where((d) => d.year == month.year && d.month == month.month);
    final trained = {for (final d in days) weekStartOf(d)};
    return _monthWeeks(month).where(trained.contains).length;
  }

  double _kmOf(Iterable<LoggedSession> list) => list.fold(
      0.0, (a, s) => a + s.exercises.fold(0.0, (b, e) => b + e.sets.fold(0.0, (c, x) => c + (x.km ?? 0))));

  Set<DateTime> _weighDays(DateTime from, DateTime to) =>
      {for (final b in bodyweight) if (!dayOf(b.date).isBefore(from) && dayOf(b.date).isBefore(to)) dayOf(b.date)};

  MonthPlan? _buildPlan(DateTime month) {
    if (sessions.isEmpty) return null;
    final end = DateTime(month.year, month.month + 1);
    final before = [for (final s in sessions) if (s.dayKey.isBefore(month)) s];
    final first = sessions.map((s) => s.dayKey).reduce((a, b) => a.isBefore(b) ? a : b);
    final months = [
      for (var i = 1; i <= 3; i++)
        if (!DateTime(month.year, month.month - i).isBefore(DateTime(first.year, first.month)))
          DateTime(month.year, month.month - i),
    ];
    final recent = [
      for (final m in months) ..._sessionsBetween(m, DateTime(m.year, m.month + 1)),
    ];
    final known = before.isEmpty ? _sessionsBetween(month, end) : recent;
    double average(num Function(DateTime from, DateTime to) of) => months.isEmpty
        ? 0
        : months.fold(0.0, (a, m) => a + of(m, DateTime(m.year, m.month + 1))) / months.length;
    int target(num avg, {required int step, required int min, required int max}) =>
        months.isEmpty ? min : stretchTarget(avg, step: step, min: min, max: max);
    final turn = month.year * 12 + month.month;

    final weekTotal = months.fold(0, (a, m) => a + _monthWeeks(m).length);
    final steady = weekTotal == 0 || months.fold(0, (a, m) => a + _weeksTrained(m)) >= weekTotal * 0.75;
    final habit = steady
        ? MonthGoal(GoalKind.workouts,
            target(average((a, b) => _sessionsBetween(a, b).length), step: 1, min: 4, max: 28))
        : MonthGoal(GoalKind.weeks, _monthWeeks(month).length);

    final efforts = <GoalKind>[
      if (known.any((s) => s.volume > 0)) GoalKind.volume,
      if (months.isNotEmpty && months.any((m) => recordsBetween(m, DateTime(m.year, m.month + 1)) > 0)) GoalKind.records,
      if (known.any((s) => s.durationSec >= 60)) GoalKind.minutes,
      if (_kmOf(known) > 0) GoalKind.km,
    ];
    final effortKind = efforts.isEmpty ? GoalKind.minutes : efforts[turn % efforts.length];
    final effort = MonthGoal(
        effortKind,
        switch (effortKind) {
          GoalKind.volume => target(average((a, b) => _sessionsBetween(a, b).fold(0.0, (n, s) => n + s.volume)),
              step: 500, min: 1000, max: 1000000),
          GoalKind.records => target(average(recordsBetween), step: 1, min: 1, max: 10),
          GoalKind.km => target(average((a, b) => _kmOf(_sessionsBetween(a, b))), step: 1, min: 5, max: 200),
          _ => target(average((a, b) => _sessionsBetween(a, b).fold(0, (n, s) => n + s.durationSec) / 60),
              step: 15, min: 60, max: 1500),
        });

    final knownSports = _sportsIn(before.isEmpty ? _sessionsBetween(month, end) : before);
    final extras = <GoalKind>[
      if (_liftedIn(known).isNotEmpty) ...[GoalKind.newExercises, GoalKind.muscles],
      if (showWeight && months.isNotEmpty && _weighDays(months.last, month).isNotEmpty) GoalKind.weighIns,
      if (knownSports.isNotEmpty && knownSports.length < kLoggableSports.length) GoalKind.newSport,
    ];
    final extraKind = extras.isEmpty ? GoalKind.newExercises : extras[turn % extras.length];
    final skip = extraKind == GoalKind.newSport
        ? knownSports.toList()
        : extraKind == GoalKind.newExercises
            ? {for (final e in _liftedIn(before.isEmpty ? _sessionsBetween(month, end) : before)) e.id}.toList()
            : const <String>[];
    double newPerMonth() => average((a, b) {
          final old = {for (final e in _liftedIn([for (final s in sessions) if (s.dayKey.isBefore(a)) s])) e.id};
          return old.isEmpty ? 0 : {for (final e in _liftedIn(_sessionsBetween(a, b))) e.id}.difference(old).length;
        });
    final extra = MonthGoal(
        extraKind,
        switch (extraKind) {
          GoalKind.newExercises => target(newPerMonth(), step: 1, min: 2, max: 4),
          GoalKind.muscles => 6,
          GoalKind.weighIns => target(average((a, b) => _weighDays(a, b).length), step: 1, min: 4, max: 12),
          _ => 1,
        });
    return MonthPlan(month, [habit, effort, extra], skip: skip);
  }

  MonthPlan? get currentPlan {
    final month = _thisMonth;
    final old = monthPlan;
    if (old != null && old.month == month) return old;
    final next = _buildPlan(month);
    if (old != null && old.month.isBefore(month) && _planDone(old)) goldMonths.add(_monthId(old.month));
    if (next != null) {
      monthPlan = next;
      _persist();
    }
    return next;
  }

  double goalValue(MonthPlan plan, GoalKind kind) => _remember(('goal', plan.month, kind), () {
        final from = plan.month;
        final to = DateTime(from.year, from.month + 1);
        final list = _sessionsBetween(from, to);
        return switch (kind) {
          GoalKind.workouts => list.length.toDouble(),
          GoalKind.weeks => _weeksTrained(from).toDouble(),
          GoalKind.volume => list.fold(0.0, (a, s) => a + s.volume),
          GoalKind.records => recordsBetween(from, to).toDouble(),
          GoalKind.minutes => (list.fold(0, (a, s) => a + s.durationSec) ~/ 60).toDouble(),
          GoalKind.km => _kmOf(list),
          GoalKind.newExercises => {for (final e in _liftedIn(list)) e.id}.difference(plan.skip.toSet()).length.toDouble(),
          GoalKind.muscles => _muscleGroupsIn(list).length.toDouble(),
          GoalKind.weighIns => _weighDays(from, to).length.toDouble(),
          GoalKind.newSport => _sportsIn(list).difference(plan.skip.toSet()).length.toDouble(),
        };
      }, (identityHashCode(plan), bodyweight.length, weekStartDay));

  bool goalDone(MonthPlan plan, MonthGoal g) => goalValue(plan, g.kind) >= g.target - 1e-6;

  int goalsDone(MonthPlan plan) => plan.goals.where((g) => goalDone(plan, g)).length;

  bool _planDone(MonthPlan plan) => goalsDone(plan) == plan.goals.length;

  bool get goldDue {
    if (!gamification || !onboarded) return false;
    final plan = currentPlan;
    return plan != null && !goldMonths.contains(_monthId(plan.month)) && _planDone(plan);
  }

  bool get goldThisMonth => goldMonths.contains(_monthId(_thisMonth));

  void markGold() {
    goldMonths.add(_monthId(_thisMonth));
    _persist();
    notifyListeners();
  }

  int ownValue(OwnChallenge c) {
    if (c.value case final v?) return v;
    final today = todayDate();
    final last = c.end.isBefore(today) ? c.end : today;
    final days = [for (var d = c.start; !d.isAfter(last); d = shiftDays(d, 1)) d];
    final list = _sessionsBetween(c.start, shiftDays(last, 1));
    return switch (c.metric) {
      OwnMetric.workouts => list.length,
      OwnMetric.minutes => list.fold(0, (a, s) => a + s.durationSec) ~/ 60,
      OwnMetric.km => (_kmOf(list) + 1e-6).floor(),
      OwnMetric.steps => days.fold(0, (a, d) => a + stepsOnDay(d)),
      OwnMetric.water => days.fold(0, (a, d) => a + waterOn(d)),
      OwnMetric.sleep => days.where((d) => (sleepHoursOn(d) ?? 0) >= 7).length,
      OwnMetric.food => days.where((d) => entriesOn(d).isNotEmpty || fastOn(d) != null).length,
      OwnMetric.mood => days.where((d) => moodOn(d) != null).length,
      OwnMetric.habit => days.fold(0, (a, d) => a + (c.counts[_dayId(d)] ?? 0)),
    };
  }

  bool ownReached(OwnChallenge c) => ownValue(c) >= c.target;

  void settleChallenges() {
    final today = todayDate();
    final over = [for (final c in ownChallenges) if (c.end.isBefore(today)) c];
    if (over.isEmpty) return;
    for (final c in over) {
      _retire(c);
    }
    _persist();
  }

  void _retire(OwnChallenge c) {
    c.value = ownValue(c);
    ownChallenges.remove(c);
    pastChallenges.insert(0, c);
    if (pastChallenges.length > 40) pastChallenges.removeLast();
  }

  List<OwnChallenge> get runningChallenges => [for (final c in ownChallenges) if (!c.end.isBefore(todayDate())) c];

  bool get canAddChallenge => runningChallenges.where((c) => !ownReached(c)).length < kOwnLimit;

  bool metricOffered(OwnMetric m) => switch (m) {
        OwnMetric.steps => stepsOn && stepsAvailable,
        OwnMetric.water || OwnMetric.food => nutritionBeta,
        _ => true,
      };

  OwnChallenge? addChallenge(OwnMetric metric, {required int target, required int days, int? idea, String name = ''}) {
    settleChallenges();
    if (!canAddChallenge || !kChallengeDays.contains(days)) return null;
    final c = OwnChallenge(
      id: 'c${DateTime.now().microsecondsSinceEpoch}-${_challengeSeq++}',
      metric: metric,
      target: target.clamp(1, ownMaxTarget(metric, days)),
      days: days,
      start: todayDate(),
      idea: idea,
      name: name.trim(),
    );
    ownChallenges.add(c);
    _persist();
    notifyListeners();
    return c;
  }

  VoidCallback removeChallenge(OwnChallenge c) {
    final own = ownChallenges.indexOf(c);
    final past = pastChallenges.indexOf(c);
    ownChallenges.remove(c);
    pastChallenges.remove(c);
    _persist();
    notifyListeners();
    return () {
      if (own >= 0) ownChallenges.insert(own.clamp(0, ownChallenges.length), c);
      if (past >= 0) pastChallenges.insert(past.clamp(0, pastChallenges.length), c);
      _persist();
      notifyListeners();
    };
  }

  void finishChallenge(OwnChallenge c) {
    if (!ownChallenges.contains(c)) return;
    _retire(c);
    _persist();
    notifyListeners();
  }

  void countHabit(OwnChallenge c, int by) {
    final today = todayDate();
    if (c.metric != OwnMetric.habit || c.end.isBefore(today)) return;
    var key = _dayId(today);
    if (by < 0 && (c.counts[key] ?? 0) <= 0) {
      final left = c.counts.entries.where((e) => e.value > 0).toList();
      if (left.isEmpty) return;
      key = left.last.key;
    }
    final next = (c.counts[key] ?? 0) + by;
    if (next <= 0) {
      c.counts.remove(key);
    } else {
      c.counts[key] = next;
    }
    _persist();
    notifyListeners();
  }

  bool get challengeCardHidden => challengeHidden == _monthId(_thisMonth);

  void hideChallengeCard() {
    challengeHidden = _monthId(_thisMonth);
    _persist();
    notifyListeners();
  }

  void resetChallenges() => loadChallenges(null);
}
