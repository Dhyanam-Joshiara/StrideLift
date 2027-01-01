# test: automated checks

More than 3,600 checks that run without a phone. GitHub runs them on every pull request, on every push to `main`, and again before it builds a release.

```
flutter test                      # everything, about ten minutes
flutter test test/split_test.dart # one file
```

## Where to look

| Area | Files |
|---|---|
| Splits and today's pick | `split_test` |
| Filter by part of a muscle | `part_filter_test` |
| GPS runs | `run_tracker_test`, `activity_map_test` |
| Intervals, training load, contrast | `training_form_test` |
| Sleep, mood and coach | `wellness_test` |
| Google Drive, also in the setup | `drive_backup_test` |
| Bugs fixed in 1.4.0 | `fixes_test` |
| Past days, moved plans, calendar, warm-up, Strava file | `easy_logging_test` |
| Updating the app | `app_updater_test` |
| Tips, tour and What's new | `tips_test` |
| Step by step guides | `guides_test` |
| My plan | `energy_plan_test` |
| Reminders | `motivation_test` |
| Medals | `medals_test`, `gamification_test` |
| Run photos, health apps, sharing | `run_photos_connect_share_test` |
| Friends, Google sign-in | `social_test`, `social_e2e_test` (skips itself without the Firebase emulators) |
| Drawings of exercises | `line_art_test`, `woman_art_test`, `body_areas_test` |
| Warm-up, workout and cool-down as one | `three_parts_test`, `workout_look_test`, `train_logging_test` |
| Usual workout, machines, bar | `usual_workout_test`, `machines_test`, `bar_weight_test` |
| Weight hints, muscle parts, strength levels | `hint_words_test`, `next_set_advice_test`, `muscle_parts_test`, `strength_calculators_test` |
| Runs in detail | `auto_pause_test`, `run_line_test`, `route_map_test`, `run_plan_test` |
| Races | `race_plan_test`, `race_screens_test` |
| The plate, one-line meals, barcodes | `food_plate_test`, `food_logging_test`, `meal_line_test`, `pack_scan_test` |
| Fasting days | `fasting_days_test` |
| Ready score, soreness, evening, patterns | `ready_score_test`, `soreness_test`, `evening_test`, `patterns_test` |
| Period log, lifestyle | `cycle_test`, `lifestyle_mood_test` |
| Missions, streaks, goals | `missions_test`, `motivation_features_test`, `goals_test` |
| Backups by themselves | `own_backup_test` |
| Screen readers, small screens | `a11y_names_test`, `bottom_edge_test`, `fix18_*_test` |
| Only English shows | `english_only_test` |
| Backup files | `backup_*_test`, `persistence_test` |
| Food | `nutrition_test`, `nutrition_log_test`, `meal_ai_test` |
| Live workout | `session_test`, `workout_flow_test`, `rest_timer_test`, `supersets_test`, `timed_and_cardio_test` |
| Routines and plans | `routines_test`, `weekly_plan_test`, `rotation_test`, `plan_*_test` |
| Imports | `import_test`, `*_import_test`, `fitnotes_backup_test` |
| Numbers | `stats_*_test`, `records_test`, `progression_test`, `calculators_test` |
| Texts | `i18n_test`, `*_l10n_test` |
| Look and layout | `theme_test`, `home_test`, `shell_*_test`, `smoke_test` |

Two text files are lists, not tests: `pending_translation_keys.txt` and `nutrition_beta_keys.txt` hold texts that are allowed to be English only.

## Writing one

Start each test from a clean app:

```dart
setUp(() async {
  SharedPreferences.setMockInitialValues({});
  await Store.instance.init();
  fit.resetAllData();
});
```

- Many older test names are in Spanish, from the original project. New ones are in English.
- For pages, check 320 px wide and text at 1.3, and that `tester.takeException()` is null.
- Tests cannot check real GPS, sound, notifications or Google sign-in. Try those on a phone.

## Pitfalls

- `flutter_test_config.dart` sets up every test file.
- Do not write a year or a month into an expected text. A test failed on New Year's Day because the app, rightly, began to show the year of an old date.
- To open the keyboard, set `tester.view.viewInsets` in real pixels: the height times `devicePixelRatio`.
- Use a fixed time when a page depends on the hour, for example `fit.soreClock`. Home looks different in the evening.
- Avoid `pumpAndSettle` on Home: its animations never settle.
- Database rules have their own tests in [`firebase/`](../firebase/README.md).
