import 'dart:math' as math;

const kLevels = 30;
const kPointsActiveDay = 10;
const kPointsRestDay = 5;
const kPointsWeekGoal = 20;
const kPointsMission = 10;
const kRestPerWeek = 2;
const kRestAfterDays = 3;
const kMissionsCounted = 3;
const kWelcomeLevelMost = 25;

int pointsForLevel(int level) {
  final n = level.clamp(1, kLevels) - 1;
  return 4 * n + 16 * n * n;
}

int levelForPoints(int points) {
  var level = 1;
  while (level < kLevels && points >= pointsForLevel(level + 1)) {
    level++;
  }
  return level;
}

int welcomePoints(int workouts, int points) =>
    math.max(0, pointsForLevel(math.min(1 + workouts ~/ 10, kWelcomeLevelMost)) - points);

class LevelView {
  const LevelView(this.points);

  final int points;

  int get level => levelForPoints(points);

  bool get top => level >= kLevels;

  int get left => top ? 0 : pointsForLevel(level + 1) - points;

  double get share {
    if (top) return 1;
    final from = pointsForLevel(level), to = pointsForLevel(level + 1);
    return ((points - from) / (to - from)).clamp(0.0, 1.0);
  }
}

class WeekShow {
  const WeekShow({this.active = 0, this.rest = 0, this.goal = 0, this.missions = 0});

  final int active;
  final int rest;
  final int goal;
  final int missions;

  static const none = WeekShow();

  int get points =>
      math.min(active, 7) * kPointsActiveDay +
      math.min(rest, kRestPerWeek) * kPointsRestDay +
      math.min(goal, 1) * kPointsWeekGoal +
      math.min(missions, kMissionsCounted) * kPointsMission;

  WeekShow atLeast(WeekShow other) => WeekShow(
        active: math.max(active, other.active),
        rest: math.max(rest, other.rest),
        goal: math.max(goal, other.goal),
        missions: math.max(missions, other.missions),
      );

  bool same(WeekShow o) => active == o.active && rest == o.rest && goal == o.goal && missions == o.missions;

  List<int> toJson() => [active, rest, goal, missions];

  static WeekShow? fromJson(Object? raw) {
    if (raw is! List || raw.length != 4 || raw.any((x) => x is! num || !x.isFinite)) return null;
    int at(int i, int max) => (raw[i] as num).toInt().clamp(0, max);
    return WeekShow(active: at(0, 7), rest: at(1, kRestPerWeek), goal: at(2, 1), missions: at(3, kMissionsCounted));
  }
}

int totalPoints(Iterable<WeekShow> weeks) => weeks.fold(0, (sum, w) => sum + w.points);

DateTime showWeekOf(DateTime day) => DateTime(day.year, day.month, day.day - (day.weekday - 1));

Map<DateTime, WeekShow> showWeeks({
  required Set<DateTime> active,
  required DateTime today,
  Set<DateTime> plannedRest = const {},
  Set<DateTime> goalWeeks = const {},
  Map<DateTime, int> missions = const {},
}) {
  final days = <DateTime, int>{};
  final rests = <DateTime, int>{};
  for (final d in active) {
    if (d.isAfter(today)) continue;
    final w = showWeekOf(d);
    days[w] = (days[w] ?? 0) + 1;
  }
  for (final d in plannedRest) {
    if (!d.isBefore(today) || active.contains(d)) continue;
    final earned = [for (var i = 1; i <= kRestAfterDays; i++) DateTime(d.year, d.month, d.day - i)].any(active.contains);
    if (!earned) continue;
    final w = showWeekOf(d);
    rests[w] = math.min(kRestPerWeek, (rests[w] ?? 0) + 1);
  }
  final goals = {for (final start in goalWeeks) showWeekOf(DateTime(start.year, start.month, start.day + 3))};
  final done = <DateTime, int>{};
  for (final MapEntry(key: start, value: n) in missions.entries) {
    final w = showWeekOf(DateTime(start.year, start.month, start.day + 3));
    done[w] = math.max(done[w] ?? 0, n);
  }
  return {
    for (final w in {...days.keys, ...rests.keys, ...goals, ...done.keys})
      w: WeekShow(
        active: math.min(7, days[w] ?? 0),
        rest: rests[w] ?? 0,
        goal: goals.contains(w) ? 1 : 0,
        missions: math.min(kMissionsCounted, done[w] ?? 0),
      ),
  };
}
