part of 'fit_state.dart';

const kEveningHour = 19;

mixin EveningState on SplitState, StatsState, StepsState, RunState, WellnessState, NutritionState, RoutinesState, ChallengeState, CareState {
  bool eveningRemind = false;
  int eveningMin = 20 * 60 + 30;
  DateTime? _eveningClosed;
  String? _eveningSig;

  void goEvening() => pushRoute('evening');

  bool isEvening(DateTime now) => !now.isBefore(atClock(dayOf(now), kEveningHour, 0));

  bool eveningDue(DateTime now) =>
      onboarded && isEvening(now) && _eveningClosed != dayOf(now) && (sessions.isNotEmpty || moods.isNotEmpty || sleepLog.isNotEmpty || napLog.isNotEmpty || foodLog.isNotEmpty || waterLog.isNotEmpty);

  bool get eveningOpen => _eveningClosed != todayDate();

  void closeEvening([DateTime? now]) {
    _eveningClosed = dayOf(now ?? DateTime.now());
    _eveningChanged();
  }

  void setEveningRemind(bool on) {
    eveningRemind = on;
    if (on) RestAlarm.instance.ensurePermission();
    _eveningChanged();
  }

  void setEveningMin(int minute) {
    eveningMin = minute.clamp(17 * 60, 24 * 60 - 1);
    _eveningChanged();
  }

  void _eveningChanged() {
    _persist();
    syncEveningReminder();
    notifyListeners();
  }

  GoodThing get goodToday => _remember('goodToday', () {
        final today = todayDate();
        final done = _sessionsOnDay(today);
        final earlier = sessions.reversed.where((s) => s.dayKey.isBefore(today)).firstOrNull;
        final trained = done.isNotEmpty;
        final week = hasWeeklyGoal && trained && daysDoneThisWeek == weeklyTarget;
        final night = sleepOn(today);
        final kind = planSafety?.has(HealthFact.eating) ?? false;
        return goodThing(EveningFacts(
          records: trained ? recordsBetween(today, shiftDays(today, 1)) : 0,
          daysAway: earlier == null ? 0 : daysBetween(earlier.dayKey, today),
          weekGoal: weeklyTarget,
          weekReachedToday: week,
          runKm: done.where(isRunSession).fold(0.0, (n, s) => n + runKmOf(s)),
          sets: done.fold(0, (n, s) => n + (s.exercises.any(_lifts) ? s.setCount : 0)),
          minutes: done.fold(0, (n, s) => n + s.durationSec) ~/ 60,
          steps: stepsOn ? stepsToday : 0,
          stepsGoal: stepsGoal,
          proteinReached: foodInsightsAllowed && trackerOn(Tracker.protein) && goalsFor(today).protein > 0 && totalOn(today).protein >= goalsFor(today).protein,
          waterReached: _drinksHere && waterOn(today) >= activeGoals.waterMl,
          sleptWell: (night?.praised ?? false) && night!.hours >= 7 ? night.hours : null,
          meals: kind || fastOn(today) != null ? 0 : {for (final e in entriesOn(today)) e.meal}.length,
          freeDay: dayOffOn(today) == 'rest' || (dayPick?.isRest ?? false) || restingToday,
        ));
      }, (todayDate(), stepsOn ? stepsToday : 0));

  bool get _drinksHere => nutritionBeta && trackerOn(Tracker.water) && activeGoals.waterMl > 0;

  bool get eveningWater => _drinksHere && !(fastStart != null && trackerOn(Tracker.fasting) && fastOn(todayDate()) == null);

  LoggedSession? get eveningWorkout {
    final done = _sessionsOnDay(todayDate());
    return done.reversed.where((s) => s.strain == null).firstOrNull ?? done.lastOrNull;
  }

  Meal? missingMeal(DateTime now) {
    if (!nutritionBeta || (planSafety?.has(HealthFact.eating) ?? false) || fastStart != null || fastQuiet(now)) return null;
    final today = dayOf(now);
    final days = [for (var i = 1; i <= 14; i++) entriesOn(shiftDays(today, -i))];
    final had = {for (final e in entriesOn(today)) e.meal};
    final hour = now.isBefore(atClock(today, 23, 59)) ? now.hour : 23;
    final usual = [
      for (final s in mealSlots)
        if (s.meal != Meal.snacks && (s.from ?? 24) <= hour && !had.contains(s.meal))
          if (days.where((d) => d.any((e) => e.meal == s.meal)).length >= 3) s,
    ]..sort((a, b) => a.from!.compareTo(b.from!));
    return usual.lastOrNull?.meal;
  }

  bool trainsOn(DateTime day);

  SplitDay workPlannedOn(DateTime day);

  DateTime? nextFreeAfter(DateTime day) {
    if (rotating || !trainsOn(day) || runPlannedOn(day) != null) return null;
    return [for (var i = 1; i <= 6; i++) shiftDays(day, i)].where((d) => dayOffOn(d) == null && !trainsOn(d)).firstOrNull;
  }

  void moveDay(DateTime day, DateTime to) {
    final routines = dayPickOn(day) == null ? [...routinesOn(day)] : const <Routine>[];
    if (routines.isEmpty) {
      _setDate(to, workPlannedOn(day));
      _setDate(day, SplitDay.rest);
    } else {
      for (final r in routines) {
        moveRoutineDay(r.id, day, to);
      }
      if (trainsOn(day)) _setDate(day, SplitDay.rest);
    }
    _splitChanged();
  }

  List<DateTime> eveningNotes(DateTime now) => !eveningRemind
      ? const []
      : [
          for (var i = 0; i < EveningReminder.slots; i++)
            if (shiftDays(dayOf(now), i) case final day when day != _eveningClosed)
              if (atClock(day, eveningMin ~/ 60, eveningMin % 60) case final at when at.isAfter(now)) at,
        ];

  void syncEveningReminder() {
    if (_loading) return;
    final notes = eveningNotes(DateTime.now());
    final sig = '$notes|${t.localeName}';
    if (sig == _eveningSig || (_eveningSig == null && notes.isEmpty)) return;
    _eveningSig = sig;
    EveningReminder.instance.schedule(notes);
  }

  @override
  Future<void> wellRemindersOnOpen() async {
    await super.wellRemindersOnOpen();
    syncEveningReminder();
  }

  Map<String, dynamic>? eveningJson() {
    final out = {
      if (eveningRemind) 'remind': true,
      if (eveningMin != 20 * 60 + 30) 'at': eveningMin,
      'done': ?_eveningClosed?.toIso8601String().substring(0, 10),
    };
    return out.isEmpty ? null : out;
  }

  void loadEvening(Object? raw) {
    final j = raw is Map ? raw : const {};
    eveningRemind = j['remind'] == true;
    eveningMin = j['at'] is num ? (j['at'] as num).toInt().clamp(17 * 60, 24 * 60 - 1) : 20 * 60 + 30;
    _eveningClosed = DateTime.tryParse('${j['done']}');
  }
}
