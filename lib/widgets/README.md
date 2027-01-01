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
| `quiet_button.dart` | A button that stays in the background. |
| `keep_typed.dart` | Asks before typed text is thrown away. |
| `more_below.dart` | A small sign that a page goes on. |
| `call_line.dart` | Help numbers that open the dialler. |

## Home cards

| File | What it does |
|---|---|
| `split_names.dart` | Names for splits, muscle groups and days. |
| `home_bib.dart` | The main card: the number of today's workout and how to start it. |
| `home_next.dart` | What comes next today, such as lunch or the evening. |
| `home_week.dart` | The week as one line for the gym and one per sport. |
| `guide_steps.dart` | The list of guides, one guide with its steps, and the card on Home for new people. |
| `home_slot.dart`, `home_row.dart` | The one extra card, and the row it is made of. |
| `ready_card.dart` | The ready score with its reasons and one tip. |
| `soreness_card.dart` | How do your legs feel? |
| `evening_row.dart` | The way into Evening minute. |
| `motivation_cards.dart` | Cards for a challenge, the period log or a backup. |
| `mission_card.dart`, `mission_text.dart` | The three missions of the week. |
| `week_sheet.dart` | Your week, to read and share. |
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
| `line_art.dart` | Reads and plays a drawing. `kLineArt` is the list of drawings. |
| `exercise_parts.dart` | The parts of a muscle an exercise works. |
| `part_filter.dart` | Chips to filter exercises by body area and by part of a muscle |
| `part_hints.dart` | Same part twice? Offers another one. |
| `muscle_explorer.dart` | All muscles and their work, to explore. |
| `muscle_colors.dart` | One colour per muscle group. |
| `recovery_hatch.dart` | The hatched look of a recovering muscle. |
| `form_video.dart` | Searches a video of an exercise. |
| `strength_level_card.dart` | The strength level of a lift. |
| `muscle_radar.dart`, `muscle_goals_sheet.dart` | Balance between muscles, weekly set goals. |
| `routine_folder.dart` | Routine folders. |
| `progression_sheet.dart` | Choosing how an exercise progresses. |
| `set_kind.dart` | Warm-up, drop set, failure and other set types. |
| `weight_stack_sheet.dart` | The real weights of a machine. |
| `weight_hint.dart` | The next weight with its reason. |
| `machine_sheet.dart` | Naming and choosing a machine. |
| `weight_check.dart` | Asks when a weight looks wrong. |
| `easy_plan_ask.dart` | Offers an easier plan when a ready-made one needs a barbell and you are new to it. |
| `beat_line.dart` | You against your last workout. |
| `lift_done.dart` | The page after a workout. |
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
| `progress_head.dart` | The line at the top of Progress. |
| `progress_report_view.dart` | Weekly to yearly reports. |
| `patterns_card.dart` | What works for you. |
| `goal_cards.dart` | Goal dates and how to set one. |
| `level_line.dart` | Levels as a ring, a bar and a line. |
| `challenge_text.dart` | Names and numbers of challenges. |
| `streak_sheet.dart` | Weeks in a row and passes. |

## Food

| File | What it does |
|---|---|
| `nutrition_art.dart` | Food pictures, calorie ring, water and shake drawings. |
| `plan_parts.dart` | Pieces of My plan: the plan card, notes, habits, food ideas and the weight trend. |
| `food_limits.dart` | Says why a calorie or weight goal is not offered. |
| `fuel_line.dart` | Eating around a run, as a line. |
| `fast_day_card.dart` | Fasting days: today, choosing and repeating. |

## Mood, sleep and body

| File | What it does |
|---|---|
| `mood_face.dart`, `day_head.dart`, `day_answers.dart` | The five faces, the head of the page and the questions that fit. |
| `nap_parts.dart` | Night and naps, and joining two sleeps. |
| `sleep_source.dart` | Where a night came from. |
| `cycle_lap.dart`, `cycle_calendar.dart`, `cycle_parts.dart`, `cycle_sheets.dart` | The period log: its lap, calendar, names and sheets. |

## Running and races

| File | What it does |
|---|---|
| `run_live.dart` | The run while it is recorded. |
| `run_done.dart`, `run_after_cards.dart` | The page after a run. |
| `rival_bar.dart` | Last time's you beside you. |
| `auto_pause_sheet.dart` | Settings of the automatic pause. |
| `shoe_sheet.dart` | Shoes and their distance. |
| `run_plan_parts.dart` | Running plans, goal race and race day. |
| `race_parts.dart`, `race_day_sheet.dart` | Race programmes: names, days and what to do. |
| `road.dart` | The road to race day. |
| `route_map.dart`, `map_server_sheet.dart` | The street map behind a route, and choosing another map server. |

## Routes and sharing

| File | What it does |
|---|---|
| `route_view.dart` | Draws a route, its colours and its numbers. |
| `share_cards.dart`, `share_looks.dart` | Cards to share after a workout. |
| `report_sheet.dart` | Choosing what goes in a report. |
| `share_app_row.dart` | The button "My feed", and buttons for the share apps that are installed (Instagram, WhatsApp, Snapchat, Reddit). |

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
| `tour_layer.dart` | The dark layer of a tour, with its step. |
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
| `own_backup_sheet.dart` | Backups by themselves, and bringing data back. |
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

## `look/`: the big pieces of the design

The parts every main page is built from. The reasons are in [`docs/DESIGN.md`](../../docs/DESIGN.md).

| File | What it does |
|---|---|
| `look_kit.dart` | Sizes for small and large screens, titles that fit, the big start button |
| `look_icon.dart` | Our own icons, painted in code |
| `ground.dart` | The coloured page background with its buttons |
| `bib_card.dart`, `sign_card.dart` | The race number card, and a card that looks like a sign |
| `big_clock.dart`, `big_face.dart` | The rest clock and the mood face |
| `lanes.dart`, `laps.dart`, `loads.dart` | Sets as lanes, laps, and lifted weight as a picture |
| `line_track.dart`, `week_lines.dart`, `run_line_chart.dart` | A run, a week and a trend as lines with stops |
| `race_lanes.dart` | People side by side on a track |
| `thali.dart` | The plate with its foods |

## `workout/`: the live workout

| File | What it does |
|---|---|
| `workout_ground.dart` | The frame: head, clock, bar at the bottom and times |
| `workout_lanes.dart` | The sets, with the weight on a ruler |
| `workout_hints.dart` | Hints under an exercise |
| `flow_parts.dart` | Warm-up and cool-down on the same page |
| `set_sheet.dart`, `set_words.dart` | Editing a set, and how a set is written |
| `bar_sheet.dart`, `bar_words.dart` | Bar and plates |

## Pitfalls

Widgets here must work at 320 px wide with text at 1.3, in light and dark.

## Before adding a widget

1. Is it already in `ui_kit.dart`?
2. Will two pages use it? If not, keep it private in its page.
3. Take colours from `context.gc` and text styles from `AppTheme`.
4. Respect reduced motion: `MediaQuery.maybeDisableAnimationsOf(context)`.
