# test: automated checks

More than 1,700 checks that run without a phone. GitHub runs them on every push.

```
flutter test                      # everything, two to three minutes
flutter test test/split_test.dart # one file
```

## Where to look

| Area | Files |
|---|---|
| Splits and today's pick | `split_test` |
| GPS runs | `run_tracker_test`, `activity_map_test` |
| Intervals, training load, contrast | `training_form_test` |
| Sleep, mood and coach | `wellness_test` |
| Google Drive | `drive_backup_test` |
| Bugs fixed in 1.4.0 | `fixes_test` |
| Past days, moved plans, calendar, warm-up, Strava file | `easy_logging_test` |
| Updating the app | `app_updater_test` |
| Tips, tour and What's new | `tips_test` |
| My plan | `energy_plan_test` |
| Reminders | `motivation_test` |
| Medals | `medals_test`, `gamification_test` |
| Run photos, health apps, sharing | `run_photos_connect_share_test` |
| Friends | `social_test`, `social_e2e_test` (skips itself without the Firebase emulators) |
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
- Avoid `pumpAndSettle` on Home: its animations never settle.
- Database rules have their own tests in [`firebase/`](../firebase/README.md).
