import 'dart:math' as math;

enum GoalKind { workouts, weeks, volume, records, minutes, km, newExercises, muscles, weighIns, newSport }

class MonthGoal {
  const MonthGoal(this.kind, this.target);

  final GoalKind kind;
  final int target;

  Map<String, dynamic> toJson() => {'k': kind.name, 't': target};

  static MonthGoal? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final kind = GoalKind.values.asNameMap()[raw['k']];
    final target = raw['t'];
    return kind == null || target is! num || target < 1 ? null : MonthGoal(kind, target.toInt());
  }
}

class MonthPlan {
  const MonthPlan(this.month, this.goals, {this.skip = const []});

  final DateTime month;
  final List<MonthGoal> goals;
  final List<String> skip;

  Map<String, dynamic> toJson() => {
        'month': month.toIso8601String(),
        'goals': [for (final g in goals) g.toJson()],
        if (skip.isNotEmpty) 'skip': skip,
      };

  static MonthPlan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final month = DateTime.tryParse(raw['month'] is String ? raw['month'] as String : '');
    final goals = [for (final g in raw['goals'] is List ? raw['goals'] as List : const []) ?MonthGoal.fromJson(g)];
    if (month == null || goals.isEmpty) return null;
    return MonthPlan(month, goals, skip: [...(raw['skip'] is List ? raw['skip'] as List : const []).whereType<String>()]);
  }
}

int stretchTarget(num average, {required int step, required int min, required int max}) {
  final more = math.max((average * 1.15 - 1e-9).ceil(), average.ceil() + step);
  final rounded = (more / step).ceil() * step;
  return rounded.clamp(min, max);
}

enum OwnMetric { workouts, minutes, km, steps, water, sleep, food, mood, habit }

const kChallengeDays = [7, 14, 30];
const kOwnLimit = 3;

int ownMaxTarget(OwnMetric metric, int days) => switch (metric) {
      OwnMetric.workouts => days - math.max(1, days ~/ 7),
      OwnMetric.sleep || OwnMetric.food || OwnMetric.mood => days,
      OwnMetric.minutes => days * 180,
      OwnMetric.km => days * 30,
      OwnMetric.steps => days * 15000,
      OwnMetric.water => days * 3000,
      OwnMetric.habit => days * 5,
    };

int ownStep(OwnMetric metric) => switch (metric) {
      OwnMetric.minutes => 30,
      OwnMetric.km => 5,
      OwnMetric.steps => 5000,
      OwnMetric.water => 1000,
      _ => 1,
    };

int ownDefaultTarget(OwnMetric metric, int days) => switch (metric) {
      OwnMetric.workouts => days ~/ 7 * 2 + 1,
      OwnMetric.minutes => days * 20 ~/ 30 * 30,
      OwnMetric.km => math.max(5, days ~/ 7 * 10),
      OwnMetric.steps => days * 5000,
      OwnMetric.water => days * 1500 ~/ 1000 * 1000,
      _ => math.max(1, days * 2 ~/ 3),
    };

class OwnChallenge {
  OwnChallenge({
    required this.id,
    required this.metric,
    required this.target,
    required this.days,
    required this.start,
    this.idea,
    this.name = '',
    Map<String, int>? counts,
    this.value,
  }) : counts = counts ?? {};

  final String id;
  final OwnMetric metric;
  final int target;
  final int days;
  final DateTime start;
  final int? idea;
  final String name;
  final Map<String, int> counts;
  int? value;

  DateTime get end => DateTime(start.year, start.month, start.day + days - 1);

  Map<String, dynamic> toJson() => {
        'id': id,
        'm': metric.name,
        't': target,
        'd': days,
        's': start.toIso8601String(),
        'i': ?idea,
        if (name.isNotEmpty) 'n': name,
        if (counts.isNotEmpty) 'c': counts,
        'v': ?value,
      };

  static OwnChallenge? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final metric = OwnMetric.values.asNameMap()[raw['m']];
    final start = DateTime.tryParse(raw['s'] is String ? raw['s'] as String : '');
    final target = raw['t'], days = raw['d'];
    if (metric == null || start == null || target is! num || days is! num || target < 1 || days < 1) return null;
    return OwnChallenge(
      id: '${raw['id']}',
      metric: metric,
      target: target.toInt(),
      days: days.toInt(),
      start: start,
      idea: (raw['i'] as num?)?.toInt(),
      name: raw['n'] is String ? raw['n'] as String : '',
      counts: {
        for (final e in (raw['c'] is Map ? raw['c'] as Map : const {}).entries)
          if (e.value is num) '${e.key}': (e.value as num).toInt(),
      },
      value: (raw['v'] as num?)?.toInt(),
    );
  }
}

typedef ChallengeIdea = ({OwnMetric metric, int target, int days});

const kChallengeIdeas = <ChallengeIdea>[
  (metric: OwnMetric.workouts, target: 3, days: 7),
  (metric: OwnMetric.workouts, target: 12, days: 30),
  (metric: OwnMetric.workouts, target: 6, days: 14),
  (metric: OwnMetric.workouts, target: 20, days: 30),
  (metric: OwnMetric.minutes, target: 100, days: 7),
  (metric: OwnMetric.minutes, target: 150, days: 7),
  (metric: OwnMetric.minutes, target: 300, days: 14),
  (metric: OwnMetric.minutes, target: 600, days: 30),
  (metric: OwnMetric.km, target: 10, days: 7),
  (metric: OwnMetric.km, target: 25, days: 14),
  (metric: OwnMetric.km, target: 50, days: 30),
  (metric: OwnMetric.steps, target: 35000, days: 7),
  (metric: OwnMetric.steps, target: 70000, days: 14),
  (metric: OwnMetric.steps, target: 150000, days: 30),
  (metric: OwnMetric.water, target: 10000, days: 7),
  (metric: OwnMetric.water, target: 25000, days: 14),
  (metric: OwnMetric.sleep, target: 5, days: 7),
  (metric: OwnMetric.sleep, target: 10, days: 14),
  (metric: OwnMetric.sleep, target: 20, days: 30),
  (metric: OwnMetric.food, target: 5, days: 7),
  (metric: OwnMetric.food, target: 20, days: 30),
  (metric: OwnMetric.mood, target: 5, days: 7),
  (metric: OwnMetric.mood, target: 12, days: 14),
  (metric: OwnMetric.habit, target: 10, days: 14),
  (metric: OwnMetric.habit, target: 20, days: 30),
  (metric: OwnMetric.habit, target: 5, days: 7),
];
