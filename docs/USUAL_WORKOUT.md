# Your usual workout

When you start a muscle day, StrideLift opens with what you usually do for those muscles. **Suggested** shows the app's own picks instead. The app remembers which of the two you tapped last. **Start empty** clears the list so you can search.

The rule is in `lib/models/usual_workout.dart`, the tests in `test/usual_workout_test.dart`.

## Which days count

- The last 6 weeks. All workouts of one day count as one day.
- At least 6 of every 10 working sets of the day were for the chosen muscles.
- The day trained enough of them: 1 of 1, both of 2, 2 of 3 or more. So a chest and triceps day does not count as an arm day.
- The newest 3 such days are used.

## What goes into the list

- Exercises you did on at least 2 of those days.
- If that leaves fewer than half of your newest day, the newest day is used as it is.
- Only exercises whose main muscle is one of the chosen muscles.
- Archived exercises and ones that do not fit your place are left out.
- The order is the order you usually do them in.
- The number of sets is the middle one of the three days, or the newer one of two. Warm-up sets are not counted.
- A part you saved with "Next time" is added at the end.

Without such a day you get suggestions, as before. Routines are not changed by any of this.

## Limits

The numbers 6 weeks, 3 days and 6 of 10 are simple rules we chose.
