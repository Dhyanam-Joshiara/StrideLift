part of 'fit_state.dart';

mixin PatternsState on GoalState, CareState {
  static const _patternLifts = 12;
  static const _late = 14;

  double? get patternNight => _remember('patternNight', () {
        final today = todayDate();
        final all = [for (var i = 0; i < kPatternBack; i++) ?_nightOn(shiftDays(today, -i))]..sort();
        return all.length < 2 * kSideDays ? null : (all[all.length ~/ 2] * 2).floor() / 2;
      }, todayDate());

  bool _timed(LoggedSession s) => !(s.date.minute == 0 && s.date.second == 0 && (s.date.hour == 0 || s.date.hour == 12));

  Map<PatternKind, List<PatternDay>> get _patternDays => _remember('patternDays', () {
        final today = todayDate();
        final from = shiftDays(today, -kPatternBack);
        final lifts = oneEachDay([
          for (final e in trackedExercises.take(_patternLifts))
            if (countsForMuscles(e.id))
              ...againstUsual([for (final d in _liftDays(e.id, 1)) if (!d.day.isBefore(from)) (day: d.day, value: d.value)]),
        ]);
        final runs = oneEachDay([
          for (final r in againstUsual([
            for (final s in _goalRuns)
              if (!s.dayKey.isBefore(from) && runKmOf(s) >= 1 && (s.run?.laps.isEmpty ?? true))
                (day: s.dayKey, value: runSecOf(s) * math.pow(5 / runKmOf(s), 1.06).toDouble()),
          ]))
            (day: r.day, value: -r.value),
        ]);
        final lifted = {for (final s in sessions) if (s.exercises.any(_lifts)) s.dayKey};
        final starts = <DateTime, DateTime>{
          for (final s in sessions.reversed)
            if (_timed(s) && s.exercises.any(_lifts)) s.dayKey: s.date.subtract(Duration(seconds: s.durationSec)),
        };
        final moodDays = [for (final m in moods) if (!m.day.isBefore(from)) m];
        final split = patternNight;
        List<PatternDay> night(List<DayNumber> days) => split == null
            ? const []
            : [for (final d in days) if (_nightOn(d.day) case final h?) (day: d.day, on: h >= split, value: d.value)];
        final protein = foodInsightsAllowed && trackerOn(Tracker.protein) && !(planSafety?.has(HealthFact.kidney) ?? false);
        final water = nutritionBeta && trackerOn(Tracker.water) && waterReminderOffered && activeGoals.waterMl > 0;
        bool? ateProtein(DateTime day) {
          final goal = goalsFor(day).protein;
          final total = totalOn(day);
          return goal <= 0 || entriesOn(day).length < 3 || fastQuiet(day) || !total.knows('p') ? null : total.protein >= goal;
        }

        bool? moodAfter(MoodEntry m) {
          final done = [for (final s in _sessionsOnDay(m.day)) s.date];
          return done.isEmpty ? false : done.any((d) => !m.date.isBefore(d)) ? true : null;
        }

        bool? restBefore(DateTime day) {
          if (lifted.contains(shiftDays(day, -1))) return false;
          return [for (var i = 2; i <= 7; i++) shiftDays(day, -i)].any(lifted.contains) ? true : null;
        }

        return {
          PatternKind.sleepLift: night(lifts),
          PatternKind.sleepRun: night(runs),
          PatternKind.trainMood: [
            for (final m in moodDays) if (moodAfter(m) case final on?) (day: m.day, on: on, value: m.value.toDouble()),
          ],
          PatternKind.timeLift: [
            for (final d in lifts) if (starts[d.day] case final at?) (day: d.day, on: at.hour >= _late, value: d.value),
          ],
          PatternKind.restLift: [
            for (final d in lifts) if (restBefore(d.day) case final on?) (day: d.day, on: on, value: d.value),
          ],
          if (protein)
            PatternKind.proteinLift: [
              for (final d in lifts) if (ateProtein(shiftDays(d.day, -1)) case final on?) (day: d.day, on: on, value: d.value),
            ],
          if (water)
            PatternKind.waterMood: [
              for (final m in moodDays)
                if (waterSipsOn(m.day).isNotEmpty) (day: m.day, on: waterOn(m.day) >= activeGoals.waterMl, value: m.value.toDouble()),
            ],
        };
      }, todayDate());

  List<Pattern> get patterns => _remember('patterns', () => patternsOf(_patternDays), todayDate());

  ({PatternKind kind, int days})? get patternNext => patterns.isEmpty ? patternSoon(_patternDays) : null;
}
