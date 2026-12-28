# lib/models: the data

Plain classes that describe one thing, usually with `toJson` and `fromJson`. No screens and no storage, so everything here can be tested without a phone.

## Training

| File | What it does |
|---|---|
| `exercise.dart` | `Exercise`, `Muscle` and the list of 14 muscles (`kMuscles`). `muscleFamily()` sorts them into push, pull, legs and core |
| `workout.dart` | What was done: `LoggedSession` holds `LoggedExercise`, which holds `LoggedSet`. Also `Routine` and personal records |
| `live_session.dart` | The workout in progress, before it is filed |
| `next_set_advice.dart` | The hint for the next weight ([rules](../../docs/WEIGHT_HINTS.md)) |
| `muscle_parts.dart` | Parts of a muscle, and which one got no work ([rules](../../docs/MUSCLE_PARTS.md)) |
| `progress_report.dart` | Weekly to yearly reports ([rules](../../docs/REPORTS.md)) |
| `backup_rules.dart` | When to back up, and which copies to keep ([rules](../../docs/BACKUPS.md)) |
| `progression.dart` | Rules for when to add reps or weight |
| `circuit.dart` | Timed circuits made of steps |
| `phase_clock.dart` | Counts through timed phases without drifting |
| `mobility.dart` | Which warm-up moves and stretches belong to which muscle or sport |
| `split.dart` | `SplitDay` (muscles and sports for one day), quick muscle groups and ready-made weekly splits |

## Running and routes

| File | What it does |
|---|---|
| `interval_plan.dart` | Guided intervals: `IntervalPlan` builds the steps, `IntervalGuide` follows them during a run |
| `route_track.dart` | A recorded route: points, distance, climb, splits, compact saving |

## Body, food and rest

| File | What it does |
|---|---|
| `nutrition.dart` | Foods, portions, meals, macros, amino acids, recipes and goals |
| `energy_plan.dart` | The calorie plan as pure logic: questions, safety rules, paces, macros. See [`docs/CALORIE_PLAN.md`](../../docs/CALORIE_PLAN.md) |
| `wellness.dart` | One sleep and one mood entry |
| `day_sleep.dart` | Main sleep and naps of a day, and what counts for what ([rules](../../docs/MOOD_AND_SLEEP.md#naps-and-a-second-sleep)) |
| `recovery.dart` | Sauna, cold, massage and other recovery sessions |
| `measure.dart` | Body measurements |
| `progress_shot.dart` | Progress photos |

## People, places and other

| File | What it does |
|---|---|
| `profile.dart` | Name, age, height, weight and weekly goal |
| `place.dart` | A gym and the equipment it has |
| `gym_pass.dart` | Membership codes |
| `note.dart` | Journal notes and folders |
| `day_clock.dart` | `todayDate()` and the hour a new day starts. Use it instead of `DateTime.now()` to ask what day it is |
| `report_doc.dart` | The blocks a report is made of, before it becomes a PDF |

## Adding a model

1. Give every item that lives in a list an `id`. Backup merging needs it.
2. `fromJson` must survive missing or broken values. Old backups and hand-edited files reach it.
3. Leave empty values out of `toJson` to keep the saved file small.
4. Hook it into `lib/state/fit_state.dart`: saving (`toJson`), `loadFromStore`, `tryApplyBackup` and `resetAllData`.

## Pitfalls

`energy_plan.dart` holds safety limits. If you change one, update `docs/CALORIE_PLAN.md` and `test/energy_plan_test.dart` with it.
