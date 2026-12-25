import 'dart:math' as math;

import 'workout.dart';

const kLineBuckets = 6;
const kRunGain = 0.015;
const kLiftGain = 0.02;

enum LineWhat { distance, week, lift, lifted }

class LineSeries {
  const LineSeries(
    this.what, {
    this.id = '',
    this.meters = 0,
    this.reps = false,
    this.monthly = true,
    required this.ends,
    required this.values,
    this.sources = const [],
  });

  final LineWhat what;
  final String id;
  final int meters;
  final bool reps;
  final bool monthly;
  final List<DateTime> ends;
  final List<double?> values;
  final List<LoggedSession?> sources;

  bool get lowIsGood => what == LineWhat.distance;
  bool get sums => what == LineWhat.week || what == LineWhat.lifted;
  String get key => '${what.name}$id$meters';
  int get known => values.nonNulls.length;
}

DateTime _monthBack(DateTime day, int by) {
  final last = DateTime(day.year, day.month - by + 1, 0).day;
  return DateTime(day.year, day.month - by, math.min(day.day, last));
}

class LineSpan {
  const LineSpan(this.from, this.to);

  final DateTime from;
  final DateTime to;

  bool has(DateTime day) => !day.isBefore(from) && !day.isAfter(to);
}

List<LineSpan> monthSpans(DateTime today, [int n = kLineBuckets]) => [
      for (var i = n - 1; i >= 0; i--)
        LineSpan(DateTime(today.year, today.month - i), i == 0 ? today : DateTime(today.year, today.month - i + 1, 0)),
    ];

List<LineSpan> weekSpans(DateTime today, [int n = kLineBuckets]) => [
      for (var i = n - 1; i >= 0; i--)
        LineSpan(DateTime(today.year, today.month, today.day - 7 * i - 6), DateTime(today.year, today.month, today.day - 7 * i)),
    ];

List<LineSpan> rollingMonths(DateTime today, [int n = kLineBuckets]) => [
      for (var i = n - 1; i >= 0; i--)
        () {
          final to = _monthBack(today, i), before = _monthBack(today, i + 1);
          return LineSpan(DateTime(before.year, before.month, before.day + 1), to);
        }(),
    ];

bool wantsMonths(Iterable<DateTime> days, DateTime today) {
  final from = DateTime(today.year, today.month - kLineBuckets + 1);
  return {for (final d in days) if (!d.isBefore(from)) (d.year, d.month)}.length >= 3;
}

({double gain, int at})? lineGain(List<double?> values, {required bool lowIsGood, required double least}) {
  final known = [for (var i = 0; i < values.length; i++) if (values[i] != null) i];
  if (known.length < 2 || known.last < values.length - 2) return null;
  final now = values[known.last]!;
  double gain(int i) => lowIsGood ? values[i]! - now : now - values[i]!;
  double share(int i) => values[i]! <= 0 ? 0 : gain(i) / values[i]!;
  final before = known[known.length - 2], first = known.first;
  if (share(first) >= least * 1.6 && share(first) > share(before) * 2) return (gain: gain(first), at: first);
  if (share(before) >= least) return (gain: gain(before), at: before);
  return share(first) >= least * 1.6 ? (gain: gain(first), at: first) : null;
}

enum LineWord { better, most, sum, days, back, first, food, none }

class LineNews {
  const LineNews(this.word, {this.series, this.gain = 0, this.at = 0, this.n = 0});

  final LineWord word;
  final LineSeries? series;
  final double gain;
  final int at;
  final int n;
}

LineNews? seriesNews(LineSeries s) {
  if (!s.sums) {
    final up = lineGain(s.values, lowIsGood: s.lowIsGood, least: s.lowIsGood ? kRunGain : kLiftGain);
    return up == null ? null : LineNews(LineWord.better, series: s, gain: up.gain, at: up.at);
  }
  final now = s.values.last ?? 0;
  if (now <= 0) return null;
  final before = [for (final v in s.values.take(s.values.length - 1)) if ((v ?? 0) > 0) v!];
  final most = before.length >= 3 && before.every((v) => now > v * 1.03);
  return LineNews(most ? LineWord.most : LineWord.sum, series: s, gain: now);
}

LineNews lineNews({
  required List<LineSeries> series,
  LineSeries? shown,
  required int daysTrained,
  required int workouts,
  required int foodDays,
}) {
  if (workouts == 0) return foodDays >= 2 ? LineNews(LineWord.food, n: foodDays) : const LineNews(LineWord.none);
  if (workouts <= 2 && daysTrained > 0) return LineNews(LineWord.first, n: workouts);
  if (daysTrained == 0) return LineNews(LineWord.back, n: workouts);
  final own = shown == null ? null : seriesNews(shown);
  if (own != null) return own;
  for (final s in series) {
    if (s.what == LineWhat.lifted) continue;
    final news = seriesNews(s);
    if (news != null && news.word != LineWord.sum) return news;
  }
  return LineNews(LineWord.days, n: daysTrained);
}
