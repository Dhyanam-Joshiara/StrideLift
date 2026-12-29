# lib/widgets: shared building blocks

Pieces used by more than one page. Look here before making a new one, especially in `ui_kit.dart`.

## Basics

| File | What it does |
|---|---|
| `ui_kit.dart` | Buttons, cards, headers, switches, steppers, option lists, `AppSheet`. The first place to look. |
| `glass.dart` | Bottom sheets (`showAppSheet`) and the blurred edges. |
| `dialogs.dart` | `askConfirm`, `askText`, `askNumber`. |
| `track_lanes.dart` | The blue track card with its yellow lap. One per screen. |
| `sheet_page.dart` | A page with a title that shrinks on scroll. |
| `liquid_notch.dart` | Short messages at the top (`showNotchToast`). |
| `svg_icon.dart` | Small icons drawn from paths. |
| `app_background.dart` | The dotted background. |
| `keyboard_guard.dart`, `scroll_away.dart` | Hiding things while typing or scrolling. |
| `entrance.dart`, `shimmer.dart`, `rolling_text.dart`, `name_ticker.dart` | Movement: entering, loading, counting, scrolling names. |

## Home cards

| File | What it does |
|---|---|
| `split_names.dart` | Names for splits, muscle groups and days. |
| `today_cards.dart` | The coach line and the card of a run in progress. |
| `motivation_sheet.dart` | The line of the day, the card offering reminders, and the reminder settings. |
| `log_sheet.dart` | The + sheet, and the tiles that log food, water, sleep, mood, weight and sports for any day. |
| `calendar_card.dart` | The calendar with dates, as one week or a month. |
| `mobility_sheet.dart` | Guided warm-up and cool-down with a timer. |
| `steps_card.dart`, `health_cards.dart` | Steps and Health Connect values. |
| `home_folder.dart` | The folder look used on the food page. |
| `home_cards_panel.dart` | Choosing and ordering the home cards. |
| `check_in.dart` | How ready you feel before training. |
| `day_off_sheet.dart` | Marking a day off. |

## Exercises, muscles and routines

| File | What it does |
|---|---|
| `body_map.dart` | The tappable body, muscle heat and recovery maps. |
| `exercise_art.dart` | Draws and animates an exercise from `assets/lines`. |
| `exercise_media.dart`, `exercise_preview.dart`, `exercise_history_sheet.dart` | Own photos and videos, quick preview, past sets. |
| `detailed_targets.dart`, `detailed_muscle_breakdown.dart` | Finer muscle regions. |
| `zoom_view.dart` | Full-screen pictures with pinch and double-tap zoom. |
| `muscle_target_card.dart` | Which muscles an exercise works, on a body drawing. |
| `muscle_radar.dart`, `muscle_goals_sheet.dart` | Balance between muscles, weekly set goals. |
| `routine_folder.dart` | Routine folders. |
| `progression_sheet.dart` | Choosing how an exercise progresses. |
| `set_kind.dart` | Warm-up, drop set, failure and other set types. |
| `weight_stack_sheet.dart` | The real weights of a machine. |
| `workout_notes.dart` | Notes on a set, exercise or workout. |
| `race_sheet.dart` | Compares the live workout with the last one. |

## Timers

| File | What it does |
|---|---|
| `timer_panel.dart`, `stopwatch_card.dart`, `start_countdown.dart`, `rest_glow.dart` | Rest timer, stopwatch, countdown and the glow when rest ends. |

## Charts and numbers

| File | What it does |
|---|---|
| `charts.dart` | Volume, trend, sparkline, heatmap and goal ring. |
| `ruler_picker.dart`, `body_rulers.dart` | Choosing a number by sliding a ruler. |
| `activity_guide.dart` | Helps choose a daily activity level. |
| `when_row.dart` | A row to choose date and time. |
| `year_card.dart` | The year label on yearly cards. |

## Food

| File | What it does |
|---|---|
| `nutrition_art.dart` | Food pictures, calorie ring, water and shake drawings. |
| `plan_parts.dart` | Pieces of My plan: the plan card, notes, habits, food ideas and the weight trend. |

## Routes and sharing

| File | What it does |
|---|---|
| `route_view.dart` | Draws a route, its colours and its numbers. |
| `share_cards.dart`, `share_looks.dart` | Cards to share after a workout. |
| `report_sheet.dart` | Choosing what goes in a report. |
| `share_app_row.dart` | Buttons for the share apps that are installed (Instagram, WhatsApp, Snapchat, Reddit). |

## Celebrations

| File | What it does |
|---|---|
| `celebration.dart`, `award_celebration.dart` | Confetti and new medals. |
| `medal.dart`, `medal_shelf.dart` | Medals, flat and spinning. |
| `painted_medal.dart` | Draws medals that have no picture file. |
| `snow.dart`, `fairy_lights.dart` | Seasonal decoration. |

## Photos and files

| File | What it does |
|---|---|
| `photo_source_sheet.dart`, `photo_crop.dart`, `cutout_editor.dart` | Taking, cropping and cutting out photos. |
| `profile_avatar.dart`, `local_image.dart`, `file_thumb.dart` | Showing a photo from the phone. |
| `color_pick_sheet.dart` | Choosing any colour. |

## Tips and tour

| File | What it does |
|---|---|
| `guide_host.dart` | Sits over the app and shows the tour, "What's new" and the update pop-up when nothing else is in the way. |
| `tip_cards.dart` | One tip as a row, the news sheet and the hint at the top of a page. |
| `tour_target.dart` | Marks a widget so the tour can point at it. |

To make the tour point at something new, wrap it in `TourTarget` with the tip's id and add a tour tip in `lib/catalog/tips.dart`.

## Journal and passes

| File | What it does |
|---|---|
| `note_kit.dart`, `note_folder.dart` | Notes and their folders. |
| `gym_pass_card.dart` | Shows a membership code. |

## Settings sheets

| File | What it does |
|---|---|
| `update_sheet.dart` | The update card on Home, its sheet, and the update settings on About. |
| `drive_backup_sheet.dart` | Google Drive backup. |
| `auto_backup_sheet.dart` | Backup to a folder. |
| `import_card.dart`, `hevy_paste_sheet.dart` | Importing from other apps. |
| `app_icon_sheet.dart` | Choosing the launcher icon. |
| `voice_sheet.dart` | Voice language and test. |
| `nfc_sheet.dart`, `quick_tiles_sheet.dart`, `watch_sheet.dart` | Setting up tags, tiles and the watch. |
| `speed_panel.dart` | Turning off effects on slow phones. |
| `server_card.dart` | Status of the server in the web version. |
| `settings_showcase.dart` | Small previews inside settings. |

## Home screen widgets

| File | What it does |
|---|---|
| `home_widget_views.dart` | The Android and iOS widgets, drawn in Flutter. |
| `widget_showcase.dart` | Their previews in settings. |

## Drawings

| File | What it does |
|---|---|
| `tool_art.dart`, `recovery_art.dart` | Pictures for calculators and recovery. |

## Pitfalls

Widgets here must work at 320 px wide with text at 1.3, in light and dark.

## Before adding a widget

1. Is it already in `ui_kit.dart`?
2. Will two pages use it? If not, keep it private in its page.
3. Take colours from `context.gc` and text styles from `AppTheme`.
4. Respect reduced motion: `MediaQuery.maybeDisableAnimationsOf(context)`.
