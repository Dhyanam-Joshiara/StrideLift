part of 'fit_state.dart';

mixin NextSetState on FitCore, NotesState, StatsState, WellnessState, LifestyleState, NutritionState, EnergyPlanState, TrainingState, WorkoutState, BarCountState {
  BreathCue? breathCueOf(Exercise e) =>
      breathCue(e, kind: kindOf(e), timed: isTimed(e.id), steps: activeExerciseSteps(e));

  List<YogaFlow> get yogaFlows => [
        for (final f in kYogaFlows)
          if (!expecting || !f.poses.any((p) => kYogaOnBelly.contains(p) || kYogaOnBack.contains(p))) f,
      ];

  bool get strongBreathing =>
      !knownUnderAge &&
      !expecting &&
      !(planSafety?.has(HealthFact.heart) ?? false) &&
      !(planSafety?.has(HealthFact.pressure) ?? false);

  int _liftsIn(Iterable<String> ids) => ids.where(countsForMuscles).length;

  List<PastLift> _pastOf(String id) {
    final today = todayDate();
    final homes = Map<LoggedExercise, LoggedSession>.identity();
    final want = progressHistory(id).take(12).toList();
    final wanted = Set<LoggedExercise>.identity()..addAll([for (final h in want) h.ex]);
    for (final s in sessions.reversed) {
      for (final e in s.exercises) {
        if (wanted.contains(e)) homes[e] = s;
      }
      if (homes.length == wanted.length) break;
    }
    final sore = painLately(id);
    return [
      for (final (i, h) in want.indexed)
        if (homes[h.ex] case final home?)
          PastLift(
            [
              for (final s in _mainSets(h.ex)) (reps: s.reps, kg: s.weight, rpe: s.rpe),
            ],
            place: 1 + _liftsIn([for (final e in home.exercises.takeWhile((e) => !identical(e, h.ex))) e.id]),
            daysAgo: math.max(0, daysBetween(dayOf(home.date), today)),
            pain: i == 0 && sore,
          ),
    ];
  }

  List<LoggedSet> _mainSets(LoggedExercise e) {
    final work = e.workingSets.where((s) => s.reps > 0).toList();
    final plain = [for (final s in work) if (s.kind == SetKind.normal || s.kind == SetKind.failure) s];
    return plain.isEmpty ? work : plain;
  }

  @override
  LiftSteps stepsFor(String id) {
    final assisted = isAssisted(id);
    final body = profile.weightKg > 0 ? profile.weightKg : 75.0;
    double load(double kg) => assisted ? math.max(1.0, body - kg) : loadOf(id, kg, DateTime.now());
    double barred(double from, double kg) {
      return assisted ? kg : overBar(id, from, kg);
    }

    double up(double kg) => assisted && kg <= 0 ? kg : _round3(_bumped(id, kg, assisted ? -1 : 1));
    double down(double kg) => _round3(barred(kg, _bumped(id, kg, assisted ? 1 : -1)));
    double near(double kg, double share) {
      final aim = assisted ? body - (body - kg) * share : kg * share;
      if (stackFor(id) != null) {
        final to = assisted ? snapToStack(id, aim) : floorToStack(id, aim);
        return (assisted ? to > kg : to < kg) ? to : down(kg);
      }
      if (_onSteps(id, kg, aim) case final to?) return (assisted ? to > kg + 0.001 : to < kg - 0.001) ? to : down(kg);
      final step = weightStepFor(id);
      final to = barred(kg, _round3(fromShownFor(id, _roundTo(toShownFor(id, aim), step))));
      return (assisted ? to > kg + 0.001 : to < kg - 0.001) ? to : down(kg);
    }

    return LiftSteps(up: up, down: down, near: near, load: load, repsOnly: isRepsOnly(id));
  }

  double? _nightOn(DateTime day) {
    final h = sleepHoursOn(day);
    return h == null || h < 1 || h > 16 ? null : h;
  }

  bool get knowsUsualSleep => _usualSleep != null;

  int get nightsKnown => [?_nightOn(todayDate()), ?_nightOn(shiftDays(todayDate(), -1))].length;

  double? get _usualSleep => _remember('usualSleep', () {
        final today = todayDate();
        final nights = [for (var i = 2; i < 30; i++) ?_nightOn(shiftDays(today, -i))]..sort();
        return nights.length < kUsualSleepNights ? null : nights[nights.length ~/ 2];
      }, todayDate());

  Readiness readinessFor(String muscle, {int? energyNow}) {
    final today = todayDate();
    final yesterday = shiftDays(today, -1);
    final mood = moodOn(today);
    final before = moodOn(yesterday);
    int? energyOn(DateTime day) => _sessionsOnDay(day).reversed.map((s) => s.energy).nonNulls.firstOrNull;
    final now = energyNow ?? energyOn(today);
    final usesYesterday = now == null && mood == null;
    int soft(int v) => v.clamp(2, 5);
    final eating = planSafety?.has(HealthFact.eating) ?? false;
    final days = [for (var i = 0; i <= 7; i++) dayOffOn(shiftDays(today, -i))];
    return Readiness(
      sleep: [?_nightOn(today), ?_nightOn(yesterday)],
      lastNight: _nightOn(today),
      usualSleep: _usualSleep,
      roughNight: switch (sleepOn(today)) { final n? when n.rough => n.quality, _ => null },
      energy: usesYesterday ? switch (energyOn(yesterday)) { final e? => soft(e), null => null } : now,
      mood: usesYesterday ? (before == null ? null : soft(before.value)) : mood?.value,
      fromYesterday: usesYesterday,
      feltTired: (sleepOn(today) == null ? mood?.feltTired : mood?.feltTiredAwake) ?? false,
      muscle: daysSinceTrained()[muscle] == null ? null : muscleRecovery()[muscle],
      daysSinceMuscle: daysSinceTrained()[muscle],
      legLoad: muscleFamily(muscle) == 'legs' && saidFor(muscle) == null ? enduranceLegLoad() : 0,
      weightPct: eating || !showWeight ? null : weightPaceSince(shiftDays(today, -21))?.pctPerWeek,
      ateShare: eating || (energyPlan?.habits ?? false) ? null : _ateShare(yesterday),
      sick: days.take(3).contains('sick') || (mood?.feltSick ?? false),
      injured: days.contains('injury'),
      hardRow: hardDaysInARow,
      hardWeek: trainingForm?.zone == FormZone.tooHard,
      habits: lifeLoad.points,
      steadyPlan: expecting || (planSafety?.has(HealthFact.heart) ?? false),
    );
  }

  double? _ateShare(DateTime day) {
    if (!nutritionGoalsSet || !showEnergy) return null;
    final goal = goalsFor(day).kcal;
    if (goal <= 0 || entriesOn(day).length < 3 || fastQuiet(day)) return null;
    final total = totalOn(day);
    if (!total.knows('k')) return null;
    final share = total.kcal / goal;
    return share < 0.5 ? null : share;
  }

  bool lastUnderBar(String id) => lastSetsFor(id).any((s) => s.counts && s.weight > 0 && underBar(id, s.weight));

  double? oldBarAsk(int exIdx) {
    final e = session?.exercises.elementAtOrNull(exIdx);
    if (e == null || session!.complete || painLately(e.id)) return null;
    return askOldBar(e.id);
  }

  bool _ownWay(String id) => progressRules[id]?.kind == ProgressKind.manual || progressStep[id] == 0;

  bool _hintable(int exIdx) {
    final s = session;
    final e = s?.exercises.elementAtOrNull(exIdx);
    if (s == null || e == null || !weightHints || s.manual || s.complete || s.deload) return false;
    if (modeOf(e.id).isNotEmpty || s.hintsDone.contains(e.id) || nthInSession(e) > 0) return false;
    if (e.sets.any((st) => st.done) || !e.sets.any((st) => st.counts)) return false;
    if (_ownWay(e.id) || !lastSetsFor(e.id).any((l) => l.counts && l.reps > 0)) return false;
    return !lastUnderBar(e.id) || painLately(e.id);
  }

  bool get asksEnergy {
    final s = session;
    if (s == null || !weightHints || !askCheckIn || s.manual || s.complete || s.deload) return false;
    if (s.energy != null || s.energySkipped || _anyDone(s)) return false;
    final today = todayDate();
    return moodOn(today) == null && !_sessionsOnDay(today).any((x) => x.energy != null);
  }

  bool asksEnergyAt(int exIdx) => asksEnergy && _hintable(exIdx);

  void setSessionEnergy(int? value) {
    final s = session;
    if (s == null || s.complete) return;
    s
      ..energy = value?.clamp(1, 5)
      ..energySkipped = value == null;
    persistNow();
    notifyListeners();
  }

  List<LiftSet> _nowSets(SessionExercise e) => [for (final st in e.sets) if (st.counts) (reps: st.weakReps, kg: st.weight)];

  @override
  bool painLately(String id) {
    final h = allHistory(id);
    if (h.isNotEmpty && h.first.ex.sets.any((s) => mentionsPain(s.note))) return true;
    final since = h.isEmpty ? shiftDays(todayDate(), -7) : dayOf(h.first.date);
    return notesFor(id).any((n) => !dayOf(n.date).isBefore(since) && (n.kind == NoteKind.pain || (n.kind != NoteKind.plan && mentionsPain(n.text))));
  }

  bool _painNow(SessionExercise e) =>
      painLately(e.id) || (session?.exercises ?? const <SessionExercise>[]).any((x) => x.id == e.id && x.sets.any((s) => mentionsPain(s.note)));

  NextSetAdvice? hintFor(int exIdx) => _hintable(exIdx) ? _adviceFor(exIdx) : null;

  NextSetAdvice? usedHintFor(int exIdx) {
    final s = session;
    final e = s?.exercises.elementAtOrNull(exIdx);
    if (s == null || e == null || !weightHints || s.manual || s.complete || s.deload || !e.hasUndone) return null;
    if (nthInSession(e) > 0 || _ownWay(e.id)) return null;
    final used = s.hintsUsed.contains(e.id);
    if (!used && (s.hintsDone.contains(e.id) || !e.sets.any((st) => st.done))) return null;
    return _adviceFor(exIdx);
  }

  NextSetAdvice? _adviceFor(int exIdx) {
    final s = session!;
    final e = s.exercises[exIdx];
    if (modeOf(e.id).isNotEmpty) return null;
    final past = _remember(('pastLifts', e.id), () => _pastOf(e.id), (todayDate(), sidedRepsIn(e), painLately(e.id), machineNow(e.id)));
    if (past.isEmpty) return null;
    final ready = readinessFor(e.primary, energyNow: s.energy);
    if (progressing(e.id) && !past.first.pain) {
      final move = nextTarget(e.id)?.move;
      if (move == null || move == NextMove.deload || move == NextMove.addSet) return null;
      return easeRule(
        planned: _nowSets(e),
        last: [for (final x in past.first.sets) (reps: x.reps, kg: x.kg)],
        goesUp: move == NextMove.up || move == NextMove.reps,
        steps: stepsFor(e.id),
        ready: ready,
      );
    }
    final advice = adviseNextSets(
      past: past,
      steps: stepsFor(e.id),
      ready: ready,
      count: _nowSets(e).length,
      placeNow: 1 + _liftsIn([for (final x in s.exercises.take(exIdx)) x.id]),
      daysSinceAny: _daysSinceLift,
      range: _plannedRange(e),
    );
    if (advice == null) return null;
    final plain = advice.reason == null || const [AdviceFactKind.notAllReps, AdviceFactKind.allReps, AdviceFactKind.noStep].contains(advice.reason!.kind);
    return advice.kind == AdviceKind.same && plain ? null : advice;
  }

  int? get _daysSinceLift {
    final today = todayDate();
    for (final x in sessions.reversed) {
      if (x.exercises.any((y) => countsForMuscles(y.id) && !isCardio(y.id))) return math.max(0, daysBetween(x.dayKey, today));
    }
    return null;
  }

  @override
  bool holdsMore(int exIdx) {
    final s = session;
    final e = s?.exercises.elementAtOrNull(exIdx);
    if (s == null || e == null) return false;
    if (s.deload || _painNow(e) || lastUnderBar(e.id)) return true;
    final ready = readinessFor(e.primary, energyNow: s.energy);
    if (ready.holdsBack) return true;
    if (progressing(e.id)) return ready.tiring.isNotEmpty || (_daysSinceLift ?? 0) >= kBreakDays;
    return !(_adviceFor(exIdx)?.asksMore ?? true);
  }

  ({int low, int high})? _plannedRange(SessionExercise e) {
    final r = routineById(session?.routineId ?? '');
    if (r == null || slotExercise(e.routineSlot) != e.id) return null;
    final first = [for (final p in plannedSets(r, e.routineSlot)) if (p.kind != SetKind.warmup) p].firstOrNull;
    final low = first?.reps;
    if (low == null || low <= 0) return null;
    return (low: low, high: math.max(low, first!.repsMax ?? low));
  }

  bool hintSpeaksFor(String id) {
    final s = session;
    if (s == null || s.complete) return false;
    if (s.hintsUsed.contains(id)) return true;
    final at = s.exercises.indexWhere((e) => e.id == id);
    return at >= 0 && (hintFor(at) != null || (nextTarget(id)?.up ?? false) && holdsMore(at));
  }

  bool hintChanges(int exIdx, NextSetAdvice advice) {
    final now = _nowSets(session!.exercises[exIdx]);
    for (var i = 0; i < now.length; i++) {
      final to = advice.sets[math.min(i, advice.sets.length - 1)];
      if (to.reps != now[i].reps || (to.kg - now[i].kg).abs() > 0.01) return true;
    }
    return false;
  }

  VoidCallback? useHint(int exIdx) {
    final advice = hintFor(exIdx);
    final s = session;
    if (advice == null || s == null) return null;
    final e = s.exercises[exIdx];
    final work = [for (final st in e.sets) if (st.counts) st];
    final before = [for (final st in work) (st: st, reps: st.reps, right: st.repsR, kg: st.weight, goal: st.goal, parts: [...st.parts])];
    for (final (i, st) in work.indexed) {
      final to = advice.sets[math.min(i, advice.sets.length - 1)];
      st
        ..reps = to.reps
        ..weight = to.kg
        ..goal = null;
      if (st.repsR != null) st.repsR = to.reps;
      _fitParts(e.id, st);
    }
    s.hintsDone.add(e.id);
    s.hintsUsed.add(e.id);
    persistNow();
    notifyListeners();
    return () {
      for (final b in before) {
        if (b.st.done) continue;
        b.st
          ..reps = b.reps
          ..repsR = b.right
          ..weight = b.kg
          ..goal = b.goal
          ..parts.setAll(0, b.parts.take(b.st.parts.length));
      }
      s.hintsDone.remove(e.id);
      s.hintsUsed.remove(e.id);
      persistNow();
      notifyListeners();
    };
  }

  void hideHint(int exIdx) {
    final s = session;
    final e = s?.exercises.elementAtOrNull(exIdx);
    if (s == null || e == null) return;
    s.hintsDone.add(e.id);
    persistNow();
    notifyListeners();
  }
}
