# lib/state: what the app knows

One object, `fit`, holds everything the app knows. Screens read from it and call its methods. It saves itself and tells the screens to redraw.

## Core

| File | What it does |
|---|---|
| `fit_state.dart` | Joins all the parts into `FitState`. Loading, saving, backup restore, reset and the route stack. |
| `fit_core.dart` | Shared base: units, number formatting, the session list and `_remember()`, a cache for slow sums. |
| `settings_state.dart` | Settings, theme, language and the order of the home cards. |

## Training

| File | What it does |
|---|---|
| `workout_state.dart` | The live workout: sets, rest, supersets, warm-ups, filing the session. |
| `routines_state.dart` | Routines, weekly plan and rotations. |
| `split_state.dart` | The weekly split and plans for single dates. |
| `library_state.dart` | Search, favourites, custom exercises, archived exercises. |
| `circuit_state.dart` | Saved circuits. |
| `places_state.dart` | Gyms and their equipment. |
| `detailed_muscle_state.dart` | Finer muscle targets. |
| `training_state.dart` | Which exercises a workout suggests, hints on or off, and how long it takes. |
| `next_set_state.dart` | The hint for the next weight, from past lifts, sleep, energy and pain. |
| `flow_state.dart` | Warm-up, workout and cool-down as one line. |
| `machine_state.dart` | Named machines and their own weights. |
| `bar_state.dart` | The bar and plates of barbell sets, and old sets without the bar. |
| `muscle_parts_state.dart` | Work per part of a muscle, and offers for a part that got none. |

## Running and wellness

| File | What it does |
|---|---|
| `activity_state.dart` | Filing GPS runs and other sports, weekly distance, training load. |
| `wellness_state.dart` | Sleep, mood and `coach`, the train, light or rest suggestion. |
| `steps_state.dart` | Daily steps. |
| `health_state.dart` | Values read from Health Connect. |
| `recovery_state.dart` | Recovery sessions and goals. |
| `motivation_state.dart` | Reminder settings: on or off, how often, time and topics, and the line of the day. |
| `run_state.dart` | Running plans, shoes, goal race and best times. |
| `race_state.dart` | Race programmes: weeks, days and safety questions. |
| `auto_pause_state.dart` | Automatic pause on or off per sport. |
| `ready_state.dart` | The ready score. |
| `soreness_state.dart` | The soreness question and its answers. |
| `patterns_state.dart` | What works for you. |
| `evening_state.dart` | Evening minute and its reminder. |
| `care_state.dart` | Water and bed reminders, and the shopping list. |
| `cycle_state.dart` | The period log. Its data is kept in a note of its own. |
| `lifestyle_state.dart` | Lifestyle notes and aims, and what they take off the ready score. |

## Progress

| File | What it does |
|---|---|
| `stats_state.dart` | Records, volume, calories, muscle recovery, streaks and `suggestedFocus`. |
| `awards_state.dart` | Achievements and levels. |
| `measures_state.dart` | Body measurements. |
| `timeline_state.dart` | Progress photos and muscle history. |
| `report_state.dart` | Numbers for the PDF and CSV reports. |
| `tools_state.dart` | Calculators. |
| `progress_line_state.dart` | The line at the top of Progress and the newest record. |
| `goal_state.dart` | Goal dates, and beating your last time. |
| `challenge_state.dart` | Goals of the month and own challenges. |
| `play_state.dart` | Missions and levels. |
| `streak_state.dart` | Weeks or days in a row, and rest passes. |
| `home_extra_state.dart` | Which one extra card Home shows. |

## Food and the rest

| File | What it does |
|---|---|
| `nutrition_state.dart` | Food log, water, supplements, goals, meal plans, fasting. |
| `energy_plan_state.dart` | My plan: saving, applying and checking it. Health answers are kept in a separate note that is not backed up. |
| `meal_plate_state.dart` | The plate: building, keeping and logging it. |
| `plate_state.dart` | Ideas for the plate: the usual meal, and food around a run. |
| `meal_line_state.dart` | What you chose before for a typed word. |
| `pack_state.dart` | Scanned packs and codes waiting for an answer. |
| `fast_day_state.dart` | Fasting days, weekly or on Ekadashi. |
| `notes_state.dart` | Journal. |
| `moments_state.dart` | Photos of gym moments. |
| `gym_pass_state.dart` | Membership passes. |

## How it fits together

`FitState` is a `ChangeNotifier` made of mixins. Every file here is a `part of 'fit_state.dart'`, so they share private members. A later mixin can use an earlier one, so the order in the `with` list matters.

```mermaid
graph LR
  C[fit_core] --> T[training and library] --> A[activity and wellness] --> N[food and plan] --> W[awards] --> K[workout and motivation]
```

A change always follows the same steps:

```dart
void pickToday(SplitDay? day) {
  _picked = day;          // 1. change the value
  _persist();             // 2. save soon
  notifyListeners();      // 3. redraw
}
```

## How today's workout is chosen

1. What the user picked for today (`dayPick`).
2. A routine planned for today.
3. The weekly split (`splitWeek`).
4. The app's own suggestion, from the last lifting session, habits and muscle recovery.

Ask `fit.activeSplit` for steps 1 and 3 together, and `fit.trainsOn(day)` for whether a day has training. Every place that shows today's plan uses these, so they always agree.

## Where the data is

One JSON text in the phone's preferences, written by `Store` in `lib/services/local_store.dart`. Photos are separate files. Slow sums use `_remember()`, which runs again only when sessions change.

## Adding something to remember

1. Put the value in the right mixin, or a new small one added to the `with` list and the `part` list.
2. Call `_persist()` and `notifyListeners()` after a change.
3. Write it in `toJson`, read it in `loadFromStore` and `tryApplyBackup`, and clear it in `resetAllData`.

## Pitfalls

- Old saves and backups must keep loading, so give every new field a default.
- Reminders and run photos live outside this object. Reset and restore call `Motivation`, `RunPhotos`, `Guide` and `Social` from `fit_state.dart`.
