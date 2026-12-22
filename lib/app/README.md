# lib/app: the shell

The frame around every screen. It decides which screen is showing, draws the bottom bar and reacts when the app is opened or left.

## Files

| File | What it does |
|---|---|
| `gymmane_app.dart` | The `MaterialApp`: theme, language, text size limits, title. The class keeps the name `GymManeApp` from the original project. |
| `app_shell.dart` | `AppShell` and its `_screen()` switch, which maps a route name to a screen. Also the bottom bar with the start button, page transitions, achievement pop-ups, and `playWorkout()`, the start button's action. |
| `desktop.dart` | Column layouts for wide windows (tablet and web). |

## How moving between screens works

There is no named-route table. `fit.pushRoute('split')` puts a name on a stack in the state and `_screen()` turns the name into a widget. `fit.popRoute()` goes back.

**To add a screen:** write it in `lib/screens`, add a `case` in `_screen()`, and add a `goSomething()` helper in the state file it belongs to.

## When the app is left or opened

`didChangeAppLifecycleState` saves the data, runs the folder backup and runs the Google Drive backup when the app goes to the background. When it comes back it refreshes steps, health data and widgets.

Screens in `_noParty` (`session` and `run`) never show achievement pop-ups, so nothing covers the timer.
