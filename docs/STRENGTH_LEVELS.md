# Strength levels: how the guide is made

The exercise page of a few barbell lifts shows a level from Beginner to Advanced. The Progress page uses the same table. It is a rough guide, not a grade or a target. The numbers are in `lib/catalog/movements.dart`, the sum is `strengthLevelOf` in `lib/state/training_state.dart`.

## The sum

1. **Estimated max.** The best set of the last 90 days with 12 reps or fewer: `weight x (1 + reps / 30)`, or the effort table when RPE was logged.
2. **Body weight near that day.** The closest weigh-in within 30 days. Without one, nothing is shown on the exercise page. The Progress page uses the latest weight.
3. **Ratio.** Estimated max divided by that body weight, compared with the table.

## The table

Ratio needed to reach the level. Below the first number is Beginner.

| Lift | Men: Novice | Intermediate | Advanced | Women: Novice | Intermediate | Advanced |
|---|---|---|---|---|---|---|
| Bench press | 0.70 | 1.05 | 1.45 | 0.40 | 0.65 | 0.95 |
| Squat | 0.95 | 1.40 | 1.90 | 0.65 | 1.00 | 1.45 |
| Deadlift | 1.15 | 1.65 | 2.20 | 0.80 | 1.20 | 1.70 |
| Overhead press | 0.40 | 0.65 | 0.90 | 0.25 | 0.42 | 0.62 |
| Barbell row | 0.55 | 0.85 | 1.15 | 0.35 | 0.55 | 0.80 |

These steps are the app's own choice, in round numbers. They are not copied from a published standard and were not fitted to data.

**Age.** From 40 on, each number is 1 percent lower per year, down to 60 percent at 80.

## What it cannot know

- Body weight ratios favour lighter people.
- Range of motion, bar path and equipment change what a number means.
- An estimated max from a set of 8 to 12 can be off by 10 percent or more.
