# lib/screens: full pages and their sheets

One file per page. A page reads from `fit`, shows it, and calls a method when something is tapped. Sums belong in `lib/state`, not here.

## Home and starting a workout

| File | What it does |
|---|---|
| `home_screen.dart` | Today: calendar, main card, logging tiles, coach line and the More grid. |
| `split_screen.dart` | The "What are you training today?" sheet and the weekly split editor. |
| `start_sheet.dart` | The sheet behind the start button. |
| `train_screen.dart` | Choosing muscles on the body map, then exercises. |
| `onboarding_screen.dart` | First run. |
| `welcome_back_screen.dart` | The first page after installing again: bring your data back. |
| `tips_screen.dart` | All tips, grouped, and the button to take the tour again. |

## During and after a workout

| File | What it does |
|---|---|
| `session_screen.dart` | The live workout and its finish page. The parts are in `lib/widgets/workout/` and `lib/widgets/lift_done.dart`. |
| `session_photos.dart` | Photos taken during a workout. |
| `workout_view_screen.dart` | One finished workout. |
| `history_screen.dart` | All finished workouts. |
| `circuit_screen.dart` | Timed circuits. |

## Running and sports

| File | What it does |
|---|---|
| `run_screen.dart` | GPS tracking: choose, record, pause, finish. |
| `interval_sheet.dart` | Choosing guided intervals, and the banner during a run. |
| `form_screen.dart` | Training load: fitness, fatigue and weekly distance. |
| `log_sport_sheet.dart` | Logging badminton, football and other sports by hand. |
| `routes_screen.dart` | Saved routes and fastest times. |
| `run_plan_screen.dart` | Running plans: the week, the goal race and shoes. |
| `races_screen.dart`, `race_setup.dart` | Race programmes and choosing one. |
| `station_live.dart` | Following a run-and-station session live. |
| `connect_health_screen.dart` | Connecting Samsung Health and other apps through Health Connect. |

## Exercises and routines

| File | What it does |
|---|---|
| `exercises_screen.dart` | The library with search and filters. |
| `exercise_detail_screen.dart` | One exercise: animation, steps, history, records. |
| `routines_screen.dart` | Routines, folders, weekly plan, templates. |
| `routine_edit_screen.dart` | Editing a routine. |
| `ladder_sheet.dart` | Exercises ordered from easy to hard. |
| `places_screen.dart` | Gyms and equipment. |
| `ai_plan_screen.dart` | Asking any chatbot for a plan by copy and paste. |
| `plan_import_sheet.dart` | Importing a shared plan. |
| `template_sheet.dart` | A look into a ready-made plan before adding it. |

## Food, sleep and recovery

| File | What it does |
|---|---|
| `nutrition_screen.dart` | The food page. Its parts are in [`nutrition/`](nutrition/README.md). |
| `wellness_screen.dart` | Sleep and mood. |
| `recovery_screen.dart`, `recovery_player.dart` | Recovery sessions and their guided timer. |
| `pressure_screen.dart` | Blood pressure from Health Connect. |
| `evening_screen.dart` | Evening minute: five taps to close the day. |
| `cycle_screen.dart` | The period log. |
| `lifestyle_screen.dart` | Lifestyle notes. |
| `energy_plan_screen.dart`, `energy_plan_steps.dart` | My plan: the questions, the suggested calories and the two-week check. |

## Progress

| File | What it does |
|---|---|
| `progress_screen.dart` | Charts, records, muscle map, bodyweight. |
| `trend_screen.dart` | One value over time, in detail. |
| `compare_screen.dart` | Two progress photos side by side. |
| `timeline_screen.dart` | Progress photos. |
| `measures_screen.dart` | Body measurements. |
| `awards_screen.dart` | Medals. |
| `challenges_screen.dart` | Missions, levels, goals of the month and own challenges. |
| `recap_screen.dart` | The month or year as a story. |

## Sharing

| File | What it does |
|---|---|
| `share_sheet.dart` | Share cards. |
| `sticker_screen.dart` | Workout stickers to put on a photo. |
| `strava_sheet.dart` | Exporting a workout for Strava. |

## Profile, tools and settings

| File | What it does |
|---|---|
| `profile_screen.dart` | Profile page. |
| `settings_screen.dart` | All settings and their search. |
| `about_screen.dart` | Version, licence and the credit to GymMane. The credit is required by the licence. |
| `help_topics.dart` | Answers shown in settings search. |
| `tools_screen.dart`, `tool_detail_screen.dart` | Calculators: one-rep max, plates, calories and more. |
| `notes_screen.dart`, `note_edit_screen.dart` | Journal. |
| `moments_screen.dart` | "Your photos": moments and photos taken on runs. |
| `gym_pass_screen.dart` | Membership codes. |

## Friends

The pages for friends, groups and chat are in [`social/`](social/README.md). The tile is in the More grid on Home.

## Adding a screen

1. Create the file here and read from `fit`.
2. Register it in `_screen()` in `lib/app/app_shell.dart`, and add a `goSomething()` helper.
3. Add a way in (a tile in `home_screen.dart`, a row in `settings_screen.dart` or a button).
4. Add texts to `lib/l10n/app_en.arb`, a widget test at 320 px and large text, and maybe a tip.

## Adding a setting

1. Add the value to a mixin in `lib/state` and save it in `fit_state.dart`.
2. Add a row in the matching category of `settings_screen.dart`, and its title to that category's search list.
3. If people may ask about it, add an answer in `help_topics.dart`.

## Conventions and pitfalls

- Text comes from `t.someKey`, never typed in a widget. A test checks this.
- Buttons are at least 44 px high, and icon-only buttons have a `Semantics` label.
- A choice opens a bottom sheet with `showAppSheet`. A place you stay in is a page.
- Check a new page at 320 px wide and with large text. `test/split_test.dart` shows how.
