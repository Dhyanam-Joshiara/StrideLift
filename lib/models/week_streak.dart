enum WeekMarkState { before, trained, pass, excused, missed, open }

class WeekMark {
  const WeekMark(this.start, this.state);

  final DateTime start;
  final WeekMarkState state;
}

class WeekStreak {
  const WeekStreak({required this.current, required this.best, required this.passes, required this.weeks});

  final int current;
  final int best;
  final int passes;
  final List<WeekMark> weeks;

  WeekMark markOf(DateTime start) =>
      weeks.firstWhere((w) => w.start == start, orElse: () => WeekMark(start, WeekMarkState.before));
}

const kPassEvery = 4;
const kExcusedPerYear = 4;

WeekStreak computeWeekStreak({
  required Set<DateTime> trained,
  required Set<DateTime> excused,
  required DateTime current,
  required int Function(DateTime week) capOn,
}) {
  DateTime next(DateTime d, int n) => DateTime(d.year, d.month, d.day + n * 7);
  final past = trained.where((w) => !w.isAfter(current)).toList()..sort();
  final weeks = <WeekMark>[];
  var streak = 0, best = 0, passes = 0, toward = 0;
  final freed = <int, int>{};
  for (var w = past.isEmpty ? current : past.first; !w.isAfter(current); w = next(w, 1)) {
    final cap = capOn(w);
    if (passes > cap) passes = cap;
    WeekMarkState state;
    if (trained.contains(w)) {
      state = WeekMarkState.trained;
      streak++;
      if (++toward % kPassEvery == 0 && passes < cap) passes++;
    } else if (w == current) {
      state = WeekMarkState.open;
    } else {
      final year = DateTime(w.year, w.month, w.day + 3).year;
      if (streak > 0 && excused.contains(w) && (freed[year] ?? 0) < kExcusedPerYear) {
        freed[year] = (freed[year] ?? 0) + 1;
        state = WeekMarkState.excused;
      } else if (streak > 0 && passes > 0) {
        passes--;
        state = WeekMarkState.pass;
      } else {
        state = WeekMarkState.missed;
        streak = 0;
        toward = 0;
      }
    }
    if (streak > best) best = streak;
    weeks.add(WeekMark(w, state));
  }
  return WeekStreak(current: streak, best: best, passes: passes, weeks: weeks);
}
