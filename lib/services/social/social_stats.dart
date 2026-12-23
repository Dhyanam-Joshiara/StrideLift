import '../../state/fit_state.dart';
import 'social_models.dart';

abstract class SocialSource {
  int workouts(DateTime from, DateTime to);
  int minutes(DateTime from, DateTime to);
  double km(DateTime from, DateTime to);
  int get streak;
  int get medals;
}

class FitSource implements SocialSource {
  const FitSource();

  Iterable<DateTime> _days(DateTime from, DateTime to) sync* {
    for (var d = from; d.isBefore(to); d = shiftDays(d, 1)) {
      yield d;
    }
  }

  @override
  int workouts(DateTime from, DateTime to) => _days(from, to).fold(0, (n, d) => n + fit.sessionsOn(d).length);

  @override
  int minutes(DateTime from, DateTime to) =>
      _days(from, to).fold(0, (n, d) => n + fit.sessionsOn(d).fold(0, (s, x) => s + x.durationSec)) ~/ 60;

  @override
  double km(DateTime from, DateTime to) => (fit.kmBetween(from, to) * 10).round() / 10;

  @override
  int get streak => fit.currentStreak;

  @override
  int get medals => fit.awardCount;
}

Map<String, Object?> weekStats(SocialSource source, DateTime today, Set<String> shared) {
  final from = mondayOf(today);
  final to = DateTime(from.year, from.month, from.day + 7);
  return {
    'week': isoWeek(today),
    if (shared.contains('workouts')) 'workouts': source.workouts(from, to).clamp(0, 200),
    if (shared.contains('minutes')) 'minutes': source.minutes(from, to).clamp(0, 10080),
    if (shared.contains('km')) 'km': source.km(from, to).clamp(0.0, 2000.0),
    if (shared.contains('streak')) 'streak': source.streak.clamp(0, 40000),
    if (shared.contains('medals')) 'medals': source.medals.clamp(0, 2000),
  };
}

double challengeScore(SocialSource source, GroupChallenge c) {
  final to = DateTime(c.end.year, c.end.month, c.end.day + 1);
  final value = switch (c.metric) {
    SocialMetric.workouts => source.workouts(c.start, to),
    SocialMetric.minutes => source.minutes(c.start, to),
    SocialMetric.km => source.km(c.start, to),
    SocialMetric.streak => 0,
  };
  return value.toDouble().clamp(0, 1000000);
}
