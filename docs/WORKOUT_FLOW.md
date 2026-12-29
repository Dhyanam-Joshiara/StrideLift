# Warm-up, workout, cool-down

One page from Start to the result. A track at the top shows the three parts. Nothing opens or closes in between.

The state is in `lib/state/flow_state.dart`, the parts of the page in `lib/widgets/workout/flow_parts.dart`, the tests in `test/three_parts_test.dart`.

## The path

1. Start (Home, a routine, a muscle day) opens the warm-up. The moves run by themselves with a sound and a vibration. **Next move** goes on early, **Skip warm-up** goes to the first set.
2. After the last move the first set is there, with one short message, "Warm-up done, 3 min".
3. After the last planned set: "That was the last set". **Cool down** is the yellow button, **Finish now** is above it. **Add set** and **Add exercise** are on the same page. Tap an exercise to go back to its sets.
4. The cool-down looks like the warm-up. After the last stretch the finished workout opens.
5. The result and the workout in the history show the three parts.

Pause holds the move. Leaving the workout, or the app, keeps the move and the seconds left. A move only counts down while the workout page is the open page of the app and the app is not in the background.

## When there is no warm-up and no cool-down

- the very first saved workout
- logging a past day
- sports only, cardio only or stretches only, runs, circuits and intervals
- one exercise started from the library, and the strength part of a race programme
- on the watch
- a workout taken up again with "Keep training", if it had neither part

Someone who already warmed up today gets no second warm-up, but still the cool-down. With the cool-down off, the workout ends after the last set as before.

## Switching off

Both parts have a switch in Settings (Training, found by search) and in the workout menu. Skipping the same part three times in a row brings one question, "Leave out the warm-up from now on?". It is asked once. Doing the part starts the count again. "Finish now" counts as skipping the cool-down; a workout the app ends by itself does not.

## What is saved

The time of both parts is in the length of the workout. Moves are not sets, volume or records.

| Key | Where | What |
|---|---|---|
| `flow` | the app's data, phone only | the two switches, the skip counts, the answers, when the last warm-up was |
| `wu`, `cd` | a saved workout and the running one | moves done, seconds |
| `mr`, `fl`, `ae` | the running workout | the move and the seconds left, whether this workout has the parts, whether the last-set page is open |

## Links elsewhere

The warm-up link on Home is only shown where Start does not lead to a warm-up (switched off, a sport day, before the first workout). The separate warm-up sheet stays for days without a running workout: Home after a workout, the cycle page, runs.
