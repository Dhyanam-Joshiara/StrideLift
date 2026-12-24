import 'dart:math' as math;

import 'day_clock.dart';
import 'run_plan.dart' show daysApart;

typedef DayValue = ({DateTime day, double value});

enum GoalAnswer { tooFew, stale, away, close, range, open, later, tooFast }

const kGoalWindowWeeks = 16;
const kGoalRecentWeeks = 8;
const kGoalStuckWeeks = 5;
const kGoalBreakDays = 21;
const kGoalFewestDays = 4;
const kGoalFewestWeeks = 3;
const kGoalFewestSpan = 14;
const kGoalFarWeeks = 26;
const kGoalFlat = 0.001;

class GoalRules {
  const GoalRules({
    required this.up,
    required this.fastest,
    this.oddShare = 0.12,
    this.trainedWeeks,
    this.middle = false,
    this.warnsFast = false,
  });

  final bool up;
  final double fastest;
  final double oddShare;
  final double? trainedWeeks;
  final bool middle;
  final bool warnsFast;

  static const lift = GoalRules(up: true, fastest: 0.03, trainedWeeks: 0);
  static const runTime = GoalRules(up: false, fastest: 0.015, oddShare: 0.15, trainedWeeks: 0);
  static const runFar = GoalRules(up: true, fastest: 0.10, oddShare: 0.6, trainedWeeks: 0);
}

class GoalDate {
  const GoalDate(this.answer, {this.low = 0, this.high = 0, this.missing = 0, this.level = 0, this.weekly = 0, this.days = 0, this.afterBreak = false});

  final GoalAnswer answer;
  final int low;
  final int high;
  final int missing;
  final double level;
  final double weekly;
  final int days;
  final bool afterBreak;

  bool get dated => answer == GoalAnswer.range || answer == GoalAnswer.open || answer == GoalAnswer.close;

  double get rank => switch (answer) {
        GoalAnswer.close => 0,
        GoalAnswer.range => (low + high) / 2,
        GoalAnswer.open => low * 1.5 + 2,
        GoalAnswer.later || GoalAnswer.tooFast => 60,
        GoalAnswer.away => 70,
        GoalAnswer.tooFew => 80,
        GoalAnswer.stale => 90,
      };
}

double middleOf(Iterable<double> values) {
  final v = [...values]..sort();
  if (v.isEmpty) return 0;
  final m = v.length ~/ 2;
  return v.length.isOdd ? v[m] : (v[m - 1] + v[m]) / 2;
}

List<DayValue> withoutOdd(List<DayValue> days, double share) {
  if (days.length < 4) return days;
  return [
    for (var i = 0; i < days.length; i++)
      if (() {
        final from = (i - 2).clamp(0, days.length - 5 < 0 ? 0 : days.length - 5);
        final near = [for (final d in days.skip(from).take(5)) d.value];
        final mid = middleOf(near);
        return (days[i].value - mid).abs() <= math.max(mid.abs() * share, 4 * middleOf([for (final v in near) (v - mid).abs()]).clamp(0, mid.abs() * share * 2));
      }())
        days[i],
  ];
}

typedef _Point = ({double x, double y});

double _slope(List<_Point> p) => middleOf([
      for (var i = 0; i < p.length; i++)
        for (var j = i + 1; j < p.length; j++)
          if (p[j].x - p[i].x > 0.5) (p[j].y - p[i].y) / (p[j].x - p[i].x),
    ]);

GoalDate goalDateFor({
  required List<DayValue> days,
  required double target,
  required DateTime today,
  required GoalRules rules,
}) {
  final now = dayOf(today);
  final all = [for (final d in days) if (d.value > 0 && d.value.isFinite && !dayOf(d.day).isAfter(now)) d]
    ..sort((a, b) => a.day.compareTo(b.day));
  if (all.isEmpty) return const GoalDate(GoalAnswer.tooFew, missing: kGoalFewestDays);
  if (daysApart(dayOf(all.last.day), now) > kGoalBreakDays) {
    return GoalDate(GoalAnswer.stale, level: all.last.value, days: daysApart(dayOf(all.last.day), now));
  }
  var from = 0;
  for (var i = 1; i < all.length; i++) {
    if (daysApart(dayOf(all[i - 1].day), dayOf(all[i].day)) > kGoalBreakDays) from = i;
  }
  final run = all.sublist(from);
  final kept = withoutOdd([for (final d in run) if (daysApart(dayOf(d.day), now) < kGoalWindowWeeks * 7) d], rules.oddShare);

  final weeks = <int, List<DayValue>>{};
  for (final d in kept) {
    (weeks[daysApart(dayOf(d.day), now) ~/ 7] ??= []).add(d);
  }
  double x(DateTime day) => -daysApart(dayOf(day), now) / 7;
  final points = <_Point>[
    for (final k in weeks.keys.toList()..sort((a, b) => b.compareTo(a)))
      if (rules.middle)
        (x: middleOf([for (final d in weeks[k]!) x(d.day)]), y: middleOf([for (final d in weeks[k]!) d.value]))
      else
        () {
          final best = weeks[k]!.reduce((a, b) => (rules.up ? b.value > a.value : b.value < a.value) ? b : a);
          return (x: x(best.day), y: best.value);
        }(),
  ];

  final trained = kept.map((d) => dayOf(d.day)).toSet().length;
  final span = kept.isEmpty ? 0 : daysApart(dayOf(kept.first.day), dayOf(kept.last.day));
  final short = math.max(kGoalFewestDays - trained, kGoalFewestWeeks - points.length);
  if (short > 0 || span < kGoalFewestSpan) {
    return GoalDate(GoalAnswer.tooFew, missing: math.max(1, short), level: kept.isEmpty ? all.last.value : kept.last.value, afterBreak: from > 0);
  }

  final sign = target >= points.last.y ? 1.0 : -1.0;
  final toward = rules.middle ? sign : (rules.up ? 1.0 : -1.0);
  final recent = [for (final p in points) if (p.x > -kGoalRecentWeeks) p];
  final whole = _slope(points) * toward;
  final late = recent.length >= 4 ? _slope(recent) * toward : whole;
  final last = points.last;
  final slope = late < whole ? (late * 2 + whole) / 3 : whole;
  final tail = points.length > 6 ? points.sublist(points.length - 6) : points;
  final line = middleOf([for (final p in tail) p.y + slope * toward * (last.x - p.x)]);
  final best = rules.middle
      ? line
      : tail.where((p) => p.x > last.x - 4).map((p) => p.y).reduce((a, b) => rules.up ? math.max(a, b) : math.min(a, b));
  final level = (line + best) / 2;
  final gap = (target - level) * toward;
  GoalDate say(GoalAnswer a, {int low = 0, int high = 0, double weekly = 0}) =>
      GoalDate(a, low: low, high: high, level: level, weekly: weekly * toward, days: trained, afterBreak: from > 0);

  if (gap <= level * 0.003) return say(GoalAnswer.close, low: 0, high: 1, weekly: slope);
  final flat = level * kGoalFlat;
  final fresh = [for (final p in points) if (p.x > -kGoalStuckWeeks) p.y * toward];
  final before = [for (final p in points) if (p.x <= -kGoalStuckWeeks) p.y * toward];
  final stuck = !rules.middle &&
      fresh.length >= 4 &&
      before.length >= 3 &&
      middleOf(fresh) <= middleOf(before.skip(math.max(0, before.length - 3))) + level * 0.01;
  if (slope <= flat || late <= flat / 2 || stuck) return say(GoalAnswer.away, weekly: slope);
  if (rules.warnsFast && slope > level * rules.fastest * 1.2) return say(GoalAnswer.tooFast, weekly: slope);

  final rate = math.min(slope, level * rules.fastest);
  final n = points.length;
  final mx = points.fold(0.0, (a, p) => a + p.x) / n;
  final spread = math.sqrt(points.fold(0.0, (a, p) => a + (p.x - mx) * (p.x - mx)));
  final off = 1.4826 * middleOf([for (final p in points) (p.y - (line + slope * toward * (p.x - last.x))).abs()]);
  final doubt = (spread <= 0 ? rate : 1.1 * off / spread) + rate * (0.18 + 0.6 / n);
  final fast = math.min(rate + doubt, level * rules.fastest * 1.2);
  final slow = rate - doubt;
  final years = rules.trainedWeeks == null
      ? null
      : math.max(rules.trainedWeeks!, daysApart(dayOf(all.first.day), now) / 7).clamp(10.0, 200.0);
  double? weeksAt(double r) {
    if (r <= flat / 2) return null;
    if (years == null) return gap / r;
    final p = gap / (r * years);
    return p > 6 ? null : years * (math.exp(p) - 1);
  }

  final mid = weeksAt(rate), early = weeksAt(fast) ?? 0;
  if (mid == null || mid > kGoalFarWeeks) return say(GoalAnswer.later, weekly: rate);
  final low = math.max(1, early.floor());
  final end = weeksAt(slow);
  if (end == null || end > kGoalFarWeeks || end > low * 4 + 4) return say(GoalAnswer.open, low: math.max(1, mid.round()), weekly: rate);
  return say(GoalAnswer.range, low: low, high: math.max(low + 1, end.ceil()), weekly: rate);
}
