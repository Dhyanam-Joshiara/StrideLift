part of 'fit_state.dart';

mixin ReadyState on NextSetState, CycleState, EveningState {
  static const _legWork = ['quads', 'hamstrings', 'glutes', 'calves'];

  SplitDay? get activeSplit;

  @override
  SplitDay workPlannedOn(DateTime day);

  DateTime? moveTarget(SplitDay plan, SplitDay instead);

  ({ReadyWork work, List<String> muscles}) get readyWork {
    final today = todayDate();
    if (dayOffOn(today) == 'rest') return (work: ReadyWork.rest, muscles: const []);
    final split = activeSplit;
    if (split != null) {
      if (split.isRest) return (work: ReadyWork.rest, muscles: const []);
      if (split.muscles.isNotEmpty) return (work: ReadyWork.workout, muscles: split.muscles);
      return split.sports.any(kRunIds.contains) ? (work: ReadyWork.run, muscles: _legWork) : (work: ReadyWork.sport, muscles: const []);
    }
    if (restingToday) return (work: ReadyWork.rest, muscles: const []);
    final r = todayRoutine;
    if (r != null && r.exerciseIds.isNotEmpty) {
      final plan = workPlannedOn(today);
      if (plan.muscles.isNotEmpty) return (work: ReadyWork.workout, muscles: plan.muscles);
      return plan.sports.any(kRunIds.contains) ? (work: ReadyWork.run, muscles: _legWork) : (work: ReadyWork.sport, muscles: const []);
    }
    return (work: ReadyWork.open, muscles: suggestedFocus.muscles);
  }

  String? get _painToday {
    final routine = todayRoutine;
    for (final s in routine == null ? const <({String slot, Exercise ex})>[] : routineSlots(routine)) {
      if (painLately(s.ex.id)) return s.ex.id;
    }
    final since = shiftDays(todayDate(), -2);
    for (final n in notes) {
      if (n.kind == NoteKind.pain && !dayOf(n.date).isBefore(since)) return n.exerciseId;
    }
    return null;
  }

  bool get readyKnown => sessions.isNotEmpty || sleepHoursOn(todayDate()) != null || moodOn(todayDate()) != null || dayOffOn(todayDate()) == 'sick';

  ReadyScore? get ready => !readyKnown ? null : _remember('ready', _ready, (todayDate(), DateTime.now().hour, expecting));

  ReadyScore _ready() {
    final today = todayDate();
    final plan = readyWork;
    final night = sleepOn(today);
    final mood = moodOn(today);
    final run = runWeek;
    final trained = sessions.isNotEmpty;
    final worked = workedMuscles();
    final all = muscleRecovery();
    return readyScore(ReadyInput(
      day: readinessFor(''),
      muscles: {for (final m in plan.muscles) m: readinessFor(m)},
      saidSore: {for (final m in plan.muscles) if (saidFor(m) != null) m},
      recovered: !trained
          ? null
          : plan.muscles.isNotEmpty
          ? familyRecovery(plan.muscles, legs: plan.muscles.any(_legWork.contains))
          : worked.isEmpty
          ? 1
          : worked.map((m) => all[m] ?? 1).reduce((a, b) => a + b) / worked.length,
      lastNight: _nightOn(today),
      quality: night?.quality,
      calm: night?.calm ?? true,
      mood: mood?.value,
      feltTired: mood?.feltTired ?? false,
      hardRow: hardDaysInARow,
      sickToday: dayOffOn(today) == 'sick' || (mood?.feltSick ?? false),
      careful: expecting,
      painAt: _painToday,
      breakDays: _daysSinceLift,
      runOver: run != null && run.usual > 0 && run.done > run.cap,
      runJump: runJumpAhead != null || ranFarLately,
      work: plan.work,
      lightWeek: deloadWeek,
      fasting: fastOn(today) != null,
      habitsOff: lifeLoad.off,
    ));
  }
}
