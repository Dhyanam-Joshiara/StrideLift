import 'day_clock.dart';

enum InsightKind {
  best(training: true),
  trainingFood,
  protein,
  stalled(training: true),
  volume(training: true),
  weekend,
  logging;

  const InsightKind({this.training = false});

  final bool training;
}

class Insight {
  const Insight(this.kind, {this.exerciseId = '', this.values = const [], this.weight = 0, this.before = 0});

  final InsightKind kind;
  final String exerciseId;
  final List<int> values;
  final double weight;
  final double before;

  String get key => exerciseId.isEmpty ? kind.name : '${kind.name}:$exerciseId';
}

class FoodDay {
  const FoodDay(this.day, {required this.kcal, required this.protein, required this.kcalGoal, required this.proteinGoal, this.training = false, this.proteinKnown = true});

  final bool proteinKnown;

  final DateTime day;
  final double kcal;
  final double protein;
  final int kcalGoal;
  final int proteinGoal;
  final bool training;
}

class LiftDays {
  const LiftDays(this.id, this.days);

  final String id;
  final List<({DateTime date, double value})> days;
}

double _mean(Iterable<double> v) => v.isEmpty ? 0 : v.reduce((a, b) => a + b) / v.length;

int _ago(DateTime today, DateTime day) => (today.difference(dayOf(day)).inHours / 24).round();

List<Insight> buildInsights({
  required DateTime today,
  List<FoodDay> days = const [],
  List<LiftDays> lifts = const [],
  List<int> weeks = const [],
  Set<DateTime> logged = const {},
  Set<DateTime> fasts = const {},
  bool calorieRules = true,
  bool proteinRule = true,
  bool foodRules = true,
  Set<String> hidden = const {},
  int limit = 5,
}) {
  final out = <Insight>[];
  void add(Insight i) {
    if (!hidden.contains(i.key)) out.add(i);
  }

  final food = [
    for (final d in days)
      if (_ago(today, d.day) >= 1 && _ago(today, d.day) <= 28 && d.kcal > 0 && d.kcal >= d.kcalGoal / 2) d,
  ]..sort((a, b) => a.day.compareTo(b.day));

  Insight? best;
  var bestGain = 0.0;
  Insight? stalled;
  var stalledFor = 3;
  for (final lift in lifts) {
    final all = lift.days;
    if (all.length < 3) continue;
    var top = 0;
    for (var i = 1; i < all.length; i++) {
      if (all[i].value > all[top].value) top = i;
    }
    if (all[top].value <= 0) continue;
    final earlier = [for (final p in all) if (_ago(today, p.date) > 6) p.value];
    if (_ago(today, all[top].date) <= 6 && earlier.length >= 2) {
      final was = earlier.reduce((a, b) => a > b ? a : b);
      final gain = was <= 0 ? 0.0 : all[top].value / was - 1;
      if (gain > bestGain + 0.0001) {
        bestGain = gain;
        best = Insight(InsightKind.best, exerciseId: lift.id, weight: all[top].value, before: was);
      }
    }
    final since = all.length - 1 - top;
    if (since > stalledFor && _ago(today, all.last.date) <= 28) {
      stalledFor = since;
      stalled = Insight(InsightKind.stalled, exerciseId: lift.id, values: [since], weight: all[top].value);
    }
  }
  if (best != null) add(best);

  if (foodRules && calorieRules) {
    final on = [for (final d in food) if (d.training) d.kcal];
    final off = [for (final d in food) if (!d.training) d.kcal];
    if (on.length >= 3 && off.length >= 3 && _mean(on) < _mean(off) * 0.9) {
      add(Insight(InsightKind.trainingFood, values: [_mean(on).round(), _mean(off).round()]));
    }
  }

  final sure = [for (final d in food) if (d.proteinKnown) d];
  if (foodRules && proteinRule && sure.length >= 7) {
    final last = sure.sublist(sure.length - 7);
    final got = _mean([for (final d in last) d.protein]);
    final goal = _mean([for (final d in last) d.proteinGoal.toDouble()]);
    if (goal > 0 && got < goal * 0.85) {
      add(Insight(InsightKind.protein, values: [got.round(), goal.round(), (goal - got).round()]));
    }
  }

  if (stalled != null) add(stalled);

  if (weeks.length >= 4 && weeks[0] > 0) {
    final w = weeks.sublist(0, 4);
    if (w[0] < w[1] && w[1] < w[2] && w[2] < w[3]) add(Insight(InsightKind.volume, values: w.reversed.toList()));
  }

  if (foodRules && calorieRules) {
    bool isWeekend(FoodDay d) => d.day.weekday == DateTime.saturday || d.day.weekday == DateTime.sunday;
    final ends = [for (final d in food) if (isWeekend(d)) d.kcal];
    final week = [for (final d in food) if (!isWeekend(d)) d.kcal];
    if (ends.length >= 2 && week.length >= 2 && _mean(ends) >= _mean(week) * 1.15) {
      add(Insight(InsightKind.weekend, values: [_mean(ends).round(), _mean(week).round()]));
    }
  }

  if (foodRules) {
    final recent = logged.where((d) => _ago(today, d) >= 1 && _ago(today, d) <= 14).length;
    final before = logged.any((d) => _ago(today, d) > 14);
    final fasting = fasts.where((d) => !logged.contains(d)).length;
    if (before && recent + fasting < 10) add(Insight(InsightKind.logging, values: [recent]));
  }

  return out.length > limit ? out.sublist(0, limit) : out;
}
