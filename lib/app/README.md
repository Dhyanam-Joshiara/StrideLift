# lib/app: the shell

The frame around every screen. It decides which screen is showing, draws the bottom bar and reacts when the app is opened or left.

## Files

| File | What it does |
|---|---|
| `gymmane_app.dart` | The `MaterialApp`: theme, language, text size limits, title. The class keeps the name `GymManeApp` from the original project |
| `app_shell.dart` | `AppShell` and its `_screen()` switch, which maps a route name to a screen. Bottom bar with the + button, page transitions, medal pop-ups, `playWorkout()`, and opening the page a reminder points to |
| `desktop.dart` | Column layouts for wide windows (tablet and web) |
| `date_formats.dart` | Which day a week starts on in the date pickers, and English dates while the app is English only |

The shell also places `GuideHost` (from `lib/widgets/guide_host.dart`) over the pages, which shows the tour, "What's new" and the update pop-up.

## How moving between screens works

There is no named-route table. `fit.pushRoute('split')` puts a name on a stack in the state and `_screen()` turns the name into a widget. `fit.popRoute()` goes back.

**To add a screen**

1. Write it in `lib/screens`.
2. Add a `case` in `_screen()`.
3. Add a `goSomething()` helper in the state file it belongs to.
4. If it needs a title in the top bar, add it where the shell picks titles, and consider a tip in `lib/catalog/tips.dart`.

## When the app is left or opened

`didChangeAppLifecycleState` saves the data, runs the folder backup and the Google Drive backup when the app goes to the background, and plans reminders. When it comes back it refreshes steps, health data, widgets and, if Friends is on, the friends lists.

## Pitfalls

- Screens in `_noParty` (`session` and `run`) never show medal pop-ups, so nothing covers the timer.
- Pop-ups wait while a workout, run or recovery session is going on. Keep it that way when adding one.
