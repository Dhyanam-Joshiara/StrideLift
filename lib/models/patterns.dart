import 'dart:math' as math;

import 'two_sides.dart';

enum PatternKind {
  sleepLift(2),
  sleepRun(2),
  trainMood(0.4),
  timeLift(2),
  restLift(2),
  proteinLift(2),
  waterMood(0.4);

  const PatternKind(this.smallest);

  final double smallest;

  bool get mood => this == trainMood || this == waterMood;
}

const kPatternBack = 180;
const kPatternSure = 3.0;
const kPatternShown = 3;
const kPatternHalf = 3;
const kPatternSoon = 6;
const kOddDay = 15.0;

typedef PatternDay = ({DateTime day, bool on, double value});

typedef DayNumber = ({DateTime day, double value});

class Pattern {
  const Pattern(this.kind, this.result, this.since);

  final PatternKind kind;
  final SideCompare result;
  final DateTime since;
}

List<DayNumber> againstUsual(List<DayNumber> all, {int window = 35}) {
  final out = <DayNumber>[];
  for (final (i, d) in all.indexed) {
    final x = <double>[], y = <double>[];
    for (final (j, o) in all.indexed) {
      final gap = o.day.difference(d.day).inHours / 24;
      if (j == i || gap.abs() > window || o.value <= 0) continue;
      x.add(gap);
      y.add(o.value);
    }
    if (x.length < 2 || d.value <= 0) continue;
    final mx = x.reduce((a, b) => a + b) / x.length, my = y.reduce((a, b) => a + b) / y.length;
    var usual = my;
    if (x.length >= 4) {
      var up = 0.0, down = 0.0;
      for (var k = 0; k < x.length; k++) {
        up += (x[k] - mx) * (y[k] - my);
        down += (x[k] - mx) * (x[k] - mx);
      }
      if (down > 0) usual = my - up / down * mx;
    }
    if (usual <= 0) continue;
    final off = (d.value / usual - 1) * 100;
    if (off.abs() <= kOddDay) out.add((day: d.day, value: off));
  }
  return out;
}

List<DayNumber> oneEachDay(Iterable<DayNumber> all) {
  final by = <DateTime, List<double>>{};
  for (final d in all) {
    (by[d.day] ??= []).add(d.value);
  }
  return [for (final e in by.entries) (day: e.key, value: e.value.reduce((a, b) => a + b) / e.value.length)]
    ..sort((a, b) => a.day.compareTo(b.day));
}

SideCompare? _compare(PatternKind kind, List<PatternDay> days) {
  List<double> side(Iterable<PatternDay> from, bool on) => [for (final d in from) if (d.on == on) d.value];
  final all = compareSides(side(days, true), side(days, false), smallest: kind.smallest, sure: kPatternSure);
  if (all == null || !all.clear) return all;
  final middle = days.length ~/ 2;
  final steady = [days.take(middle), days.skip(middle)].every((half) {
    final on = side(half, true), off = side(half, false);
    if (on.length < kPatternHalf || off.length < kPatternHalf) return false;
    final gap = on.reduce((a, b) => a + b) / on.length - off.reduce((a, b) => a + b) / off.length;
    return gap.sign == all.difference.sign;
  });
  return steady
      ? all
      : SideCompare(
          gap: SideGap.unclear, withAvg: all.withAvg, withoutAvg: all.withoutAvg, withDays: all.withDays, withoutDays: all.withoutDays);
}

Pattern? patternOf(PatternKind kind, List<PatternDay> days) {
  final sorted = [...days]..sort((a, b) => a.day.compareTo(b.day));
  final now = _compare(kind, sorted);
  if (now == null) return null;
  var n = sorted.length;
  while (n > 1 && _compare(kind, sorted.sublist(0, n - 1))?.gap == now.gap) {
    n--;
  }
  return Pattern(kind, now, sorted[n - 1].day);
}

List<Pattern> patternsOf(Map<PatternKind, List<PatternDay>> asked) {
  int rank(Pattern p) => p.result.clear ? 0 : p.result.gap == SideGap.same ? 1 : 2;
  final all = [for (final e in asked.entries) ?patternOf(e.key, e.value)]
    ..sort((a, b) {
      final by = rank(a).compareTo(rank(b));
      final late = b.since.compareTo(a.since);
      return by != 0 ? by : late != 0 ? late : a.kind.index.compareTo(b.kind.index);
    });
  var unclear = 0;
  return [
    for (final p in all)
      if (p.result.gap != SideGap.unclear || unclear++ == 0) p,
  ].take(kPatternShown).toList();
}

({PatternKind kind, int days})? patternSoon(Map<PatternKind, List<PatternDay>> asked) {
  ({PatternKind kind, int days})? best;
  for (final e in asked.entries) {
    final on = e.value.where((d) => d.on).length;
    final off = e.value.length - on;
    if (on == 0 || off == 0) continue;
    final int left = math.max(0, kSideDays - on) + math.max(0, kSideDays - off);
    if (left > 0 && left <= kPatternSoon && (best == null || left < best.days)) best = (kind: e.key, days: left);
  }
  return best;
}
