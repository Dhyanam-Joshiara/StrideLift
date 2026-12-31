# lib/services: talking to the outside

Everything that touches the phone, files or the network. Screens never call the phone directly; they go through a service, so tests can replace it.

## Runs with GPS

| File | What it does |
|---|---|
| `run_source.dart` | Asks for location permission and streams positions. The only file that uses the GPS package. |
| `run_tracker.dart` | Turns positions into distance, pace and splits. Filters bad positions, follows the interval plan. |
| `run_journal.dart` | Writes each position to a file during a run, so a crash loses nothing. |
| `route_import.dart` | Adds GPX files as routes. |
| `gpx_file.dart` | Reads GPX. |
| `map_tiles.dart` | Loads and keeps the pictures of the street map ([what is sent](../../docs/MAPS.md)). |

## Saving and backup

| File | What it does |
|---|---|
| `local_store.dart` | Reads and writes the app's data on the phone. |
| `media_store.dart` | Photos and videos. |
| `backup_zip.dart` | Builds, checks, restores and merges backup files. |
| `own_backup.dart`, `own_backup_pack.dart` | Backups by themselves in Documents/StrideLift, the copy for Android, and bringing data back. |
| `auto_backup.dart` | Automatic copies to a folder, and syncing through it. |
| `drive_client.dart` | The few Google Drive calls we need, with clear errors. |
| `drive_backup.dart` | Connecting, daily copies, pruning and restoring from Google Drive. |
| `merged_ids.dart` | Moves old exercise ids to new ones when loading. |
| `google_start.dart` | Starts Google sign-in once, for Drive and Friends. |

## Importing and exporting

| File | What it does |
|---|---|
| `workout_import.dart` | Reads CSV and JSON from Strong, Hevy, Liftosaur, JEFIT and others. |
| `exercise_match.dart` | Matches a foreign exercise name to ours. |
| `fitnotes_backup.dart`, `flex_backup.dart`, `gymkeeper_backup.dart` | Read the backups of those apps. |
| `sqlite_reader.dart`, `realm_reader.dart` | Read database files without native code. |
| `fit_file.dart`, `fit_export.dart` | Read and write Garmin `.fit` files. |
| `plan_share.dart` | Share a routine as a small file, and read one back. |
| `plan_pdf.dart`, `report_pdf.dart`, `report_content.dart` | Draw plans and reports as PDF. |
| `file_share.dart`, `gallery.dart` | Send a file to another app, or save it to the gallery. |
| `incoming_share.dart` | Receives text shared into the app. |

## Food

| File | What it does |
|---|---|
| `food_library.dart` | Loads `assets/data/foods.tsv` and `dishes.tsv`, and searches them in any language. |
| `meal_ai.dart` | Builds a request for any chatbot and reads the pasted answer. It never contacts one itself. |
| `pack_scanner.dart` | Opens the camera and gives back a barcode. |
| `pack_lookup.dart` | Asks Open Food Facts for one barcode ([what is sent](../../docs/BARCODES.md)). |
| `near_words.dart` | Finds a word despite a typing mistake or another spelling. |

## Timers, sound and reminders

| File | What it does |
|---|---|
| `rest_alarm.dart` | Rest timer alarm. |
| `beeper.dart` | Beeps during timed sets. |
| `alarm_store.dart` | The user's own alarm sounds. |
| `notif_sound.dart` | Notification sounds. |
| `voice_coach.dart` | Speaks with the phone's voice. Used for rests, kilometres and intervals. |
| `train_reminder.dart`, `supplement_reminder.dart`, `progress_reminder.dart` | Scheduled reminders. |
| `motivation.dart` | Plans the optional encouraging reminders for the next 14 days, and the line of the day. |
| `motivation_lines.dart` | The messages themselves. |
| `well_reminders.dart` | Reminders for water and bed, with buttons. |
| `evening_reminder.dart`, `soreness_reminder.dart`, `cycle_reminder.dart`, `fast_reminder.dart` | One quiet reminder each: Evening minute, sore muscles, period, the evening before a fasting day. |
| `run_notice.dart` | A short notice during a run, such as an automatic pause. |
| `idle_check.dart` | Asks when a workout was forgotten, and saves it. |

## Heart rate, health and watch

| File | What it does |
|---|---|
| `health_steps.dart`, `health_metrics.dart` | Health Connect on Android, Apple Health on iOS. |
| `heart_rate.dart` | Bluetooth heart rate straps and the watch sensor. |
| `librepods_hrm.dart` | Heart rate from earbuds through LibrePods. |
| `watch_link.dart`, `watch_phone.dart` | Bluetooth link between phone and watch. |
| `device_apps.dart` | Which health apps are installed, the phone maker, and opening an app. |

## Widgets, notifications and tiles

| File | What it does |
|---|---|
| `home_widget_bridge.dart`, `nutrition_widgets.dart` | Home screen widgets. |
| `live_channel.dart`, `live_workout.dart`, `live_recovery.dart` | The live notification during a workout or recovery session. |
| `quick_tiles.dart` | Quick Settings tiles. |
| `nfc_tags.dart` | Opens today's workout from an NFC tag. |

## Pictures

| File | What it does |
|---|---|
| `sticker_cutout.dart` | Cuts a person out of a photo, on the phone. |
| `video_export.dart` | Writes a share card as a video. |
| `instagram_story.dart` | Sends a card to Instagram stories. Needs an app id in `share_config.dart`. |
| `share_apps.dart` | Sends a picture straight to Instagram, WhatsApp, Snapchat or Reddit. |
| `run_photos.dart` | Photos taken while recording a run. |
| `pass_scan.dart` | Reads a QR code from a picture. |

## Phone details

| File | What it does |
|---|---|
| `app_updater.dart` | Finds a newer version on GitHub, downloads and checks it, and opens the installer. |
| `host.dart` | Whether we are on Android, iOS or neither. |
| `device_kind.dart` | Whether the phone is slow, to use lighter effects. |
| `graphics_mode.dart` | Falls back to a safer renderer after graphics crashes. |
| `screen_awake.dart` | Keeps the screen on. |
| `headphones.dart` | Whether headphones are connected. |
| `app_icon.dart` | Changes the launcher icon. |
| `community_apps.dart` | Opens the community barcode scanner. Switched off in StrideLift. |
| `trend_math.dart` | Straight-line fit for trend charts. |
| `guide.dart` | Remembers which tips were seen and whether the tour is due. |
| `progress_reports.dart` | Which progress reports are due and were shown. |

## Talking to Android

Most services use a `MethodChannel` such as `gymmane/voice`. The other side is a Kotlin file in `android/app/src/main/kotlin`. Both sides must use the same channel name.

## The network

The internet is used by:

- `app_updater.dart`: reads `update.json` from the newest release every time the app is opened, and asks the GitHub API when that file is missing. Can be switched off.
- `pack_lookup.dart`: only for a barcode you scan, after the app asked once.
- `map_tiles.dart`: only after the app asked whether it may load the street map.
- `drive_client.dart`: only after the user connects Google Drive.
- [`social/`](social/README.md): only after the user joins Friends.
- [`server/`](server/README.md): the web version only.

Logging, coaching and GPS tracking must keep working without internet.

## Adding a service

Put phone or network code in its own file with a small interface, so tests can pass a fake. Add the Kotlin side under `android/app/src/main/kotlin` if it needs a new channel, and add any queried package to `AndroidManifest.xml`.

## Testing

Services that touch the phone can be replaced in tests: `RunSource`, `RunJournal` and `DriveKeys` are interfaces, and `DriveClient` accepts a fake web client. See `test/run_tracker_test.dart` and `test/drive_backup_test.dart`.

## Pitfalls

- Services that keep their own data (`Guide`, `RunPhotos`, `Social`) must be cleared by "reset all data". Check `fit_state.dart` when adding one.
- Android only shows other apps that are listed under `<queries>` in the manifest.
