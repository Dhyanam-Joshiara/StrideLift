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
| `usual_workout.dart` | The exercises you usually do on this kind of day ([rules](../../docs/USUAL_WORKOUT.md)) |
| `machine.dart` | A named machine, its pulleys and what the weight feels like ([rules](../../docs/MACHINES.md)) |
| `bar_weight.dart` | Which bar a lift uses and what it weighs ([rules](../../docs/BAR_WEIGHT.md)) |
| `starter_load.dart` | A careful first weight for someone new to an exercise |
| `two_sides.dart` | Compares left and right |
| `beat_last.dart` | Today against the last time, set by set |
| `goal_date.dart` | When a goal could be reached, as a range ([rules](../../docs/GOALS.md)) |
| `body_areas.dart` | The names of the parts inside each muscle |
| `load_picture.dart` | Turns the lifted total into something to picture, such as rice bags or autos |

## Running and routes

| File | What it does |
|---|---|
| `interval_plan.dart` | Guided intervals: `IntervalPlan` builds the steps, `IntervalGuide` follows them during a run |
| `route_track.dart` | A recorded route: points, distance, climb, splits, compact saving |
| `run_plan.dart` | Running plans from a first 5 km to a marathon ([rules](../../docs/RUNNING_PLANS.md)) |
| `race_data.dart`, `race_plan.dart` | Race programmes for running, station races and triathlons ([rules](../../docs/RACES.md)) |
| `auto_pause.dart` | When a run pauses by itself ([rules](../../docs/AUTO_PAUSE.md)) |
| `run_line.dart` | The line of a run with its stops ([rules](../../docs/RUN_LINE.md)) |
| `run_rival.dart` | You from last time, running beside you |
| `run_details.dart` | Laps, shoe, effort and goal race of a run |
| `best_efforts.dart` | Fastest times inside longer runs, and what they say about fitness |
| `run_fuel.dart` | When to eat around a run |
| `map_math.dart` | Places on the street map ([rules](../../docs/MAPS.md)) |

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
| `ready_score.dart` | The ready score and its reasons ([rules](../../docs/READY.md)) |
| `soreness.dart` | What soreness answers do to the recovery chart ([rules](../../docs/RECOVERY.md)) |
| `patterns.dart` | What works for you: sleep and lifts, time of day and more |
| `evening.dart` | The good thing of the day for Evening minute |
| `cycle.dart` | Period log: phases, estimates and limits ([rules](../../docs/CYCLE.md)) |
| `lifestyle.dart` | Notes, aims, colours and effect of alcohol, smoking and more ([rules](../../docs/LIFESTYLE.md)) |
| `well_times.dart` | Good times for water and bed |
| `pain_words.dart` | Finds words for pain in a note |
| `sanity.dart` | Notices a weight in the wrong unit or an impossible value |

## Food in detail

| File | What it does |
|---|---|
| `meal_plate.dart` | The plate: foods and saved meals before they are logged ([rules](../../docs/FOOD_LOGGING.md)) |
| `meal_line.dart` | Reads a whole meal typed in one line ([rules](../../docs/ONE_LINE_MEALS.md)) |
| `usual_meal.dart` | The meal you usually have |
| `barcode.dart`, `food_pack.dart` | Reads a barcode, and the numbers on a pack ([rules](../../docs/BARCODES.md)) |
| `fast_day.dart`, `tithi.dart` | Fasting days, and when Ekadashi falls ([rules](../../docs/FASTING_DAYS.md)) |
| `vrat_foods.dart` | Whether a food fits a fasting day |
| `food_rules.dart` | The lowest safe calories and safe goal weights |
| `seasoning.dart` | Salt and spices by the pinch or spoon |
| `shopping.dart` | The shopping list |

## Progress and staying with it

| File | What it does |
|---|---|
| `missions.dart`, `levels.dart` | Three missions a week, and levels ([rules](../../docs/MISSIONS.md)) |
| `challenge.dart` | Goals of the month and your own challenges |
| `week_streak.dart` | Weeks in a row, with passes for a missed one |
| `progress_line.dart` | The rising line on Progress |
| `insights.dart` | Short findings from food and training |
| `home_day.dart` | Part of the day, and what comes next on Home |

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
