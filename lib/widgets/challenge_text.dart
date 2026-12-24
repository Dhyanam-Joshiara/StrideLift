import '../l10n/l10n.dart';
import '../models/challenge.dart';
import '../state/fit_state.dart';

String goalTitle(MonthGoal g) => switch (g.kind) {
      GoalKind.workouts => t.chGoalWorkouts(g.target),
      GoalKind.weeks => t.chGoalWeeks,
      GoalKind.volume => t.chGoalVolume(fit.volumeLabel(g.target.toDouble())),
      GoalKind.records => t.chGoalRecords(g.target),
      GoalKind.minutes => t.chGoalMinutes(g.target),
      GoalKind.km => t.chGoalKm(fit.distanceLabel(g.target.toDouble())),
      GoalKind.newExercises => t.chGoalNewEx(g.target),
      GoalKind.muscles => t.chGoalMuscles,
      GoalKind.weighIns => t.chGoalWeighIns(g.target),
      GoalKind.newSport => t.chGoalNewSport,
    };

String goalProgress(MonthPlan plan, MonthGoal g) {
  final value = fit.goalValue(plan, g.kind);
  final shown = value > g.target ? g.target.toDouble() : value;
  return switch (g.kind) {
    GoalKind.volume => t.chProgress(fit.volumeValue(shown, like: g.target.toDouble()), fit.volumeLabel(g.target.toDouble())),
    GoalKind.km => t.chProgress(fit.distanceValue(shown), fit.distanceLabel(g.target.toDouble())),
    _ => t.chProgress('${shown.floor()}', '${g.target}'),
  };
}

String metricName(OwnMetric m) => switch (m) {
      OwnMetric.workouts => t.chMetricWorkouts,
      OwnMetric.minutes => t.chMetricMinutes,
      OwnMetric.km => t.chMetricKm,
      OwnMetric.steps => t.chMetricSteps,
      OwnMetric.water => t.chMetricWater,
      OwnMetric.sleep => t.chMetricSleep,
      OwnMetric.food => t.chMetricFood,
      OwnMetric.mood => t.chMetricMood,
      OwnMetric.habit => t.chMetricHabit,
    };

String metricAmount(OwnMetric m, int value) => switch (m) {
      OwnMetric.water => fit.waterLabel(value),
      OwnMetric.km => fit.distanceLabel(value.toDouble()),
      _ => groupedInt(value),
    };

String ideaName(int i) => [
      t.chIdea1,
      t.chIdea2,
      t.chIdea3,
      t.chIdea4,
      t.chIdea5,
      t.chIdea6,
      t.chIdea7,
      t.chIdea8,
      t.chIdea9,
      t.chIdea10,
      t.chIdea11,
      t.chIdea12,
      t.chIdea13,
      t.chIdea14,
      t.chIdea15,
      t.chIdea16,
      t.chIdea17,
      t.chIdea18,
      t.chIdea19,
      t.chIdea20,
      t.chIdea21,
      t.chIdea22,
      t.chIdea23,
      t.chIdea24,
      t.chIdea25,
      t.chIdea26,
    ][i];

String challengeName(OwnChallenge c) {
  if (c.name.isNotEmpty) return c.name;
  final i = c.idea;
  return i != null && i >= 0 && i < kChallengeIdeas.length ? ideaName(i) : metricName(c.metric);
}

String challengeProgress(OwnChallenge c) {
  final value = fit.ownValue(c);
  return t.chProgress(metricAmount(c.metric, value > c.target ? c.target : value), metricAmount(c.metric, c.target));
}
