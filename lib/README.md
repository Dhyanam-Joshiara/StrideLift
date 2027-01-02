# lib: the app

All the Dart code of StrideLift. `main.dart` starts everything; `brand.dart` holds the app name, version and links.

## Files and folders

| Path | What it does |
|---|---|
| `main.dart` | Loads saved data, starts the services, then shows the app (phone or watch) |
| `brand.dart` | App name, version, repository address, upstream address |
| `language_config.dart` | `kEnglishOnly`: the app shows only English while it is `true` |
| `share_config.dart` | Facebook app id for direct Instagram stories. Empty by default |
| `social_config.dart` | The three Firebase values behind Friends, and the switch for chat. The values are public on purpose, see [`docs/FRIENDS_SETUP.md`](../docs/FRIENDS_SETUP.md) |
| [`app/`](app/README.md) | The shell: which screen shows, bottom bar, app start and leave |
| [`screens/`](screens/README.md) | Full pages and their sheets, including [`social/`](screens/social/README.md) |
| [`widgets/`](widgets/README.md) | Pieces shared by several pages |
| [`state/`](state/README.md) | Everything the app knows, in one object called `fit` |
| [`models/`](models/README.md) | Plain data classes |
| [`services/`](services/README.md) | GPS, files, backup, sound, health, notifications, [friends](services/social/README.md) |
| [`catalog/`](catalog/README.md) | Built-in exercises, programmes, body drawings, medals, guides, tips |
| [`l10n/`](l10n/README.md) | Texts. English for now, 21 other languages are kept |
| [`theme/`](theme/README.md) | Colours and text styles |
| [`wear/`](wear/README.md) | The watch interface |

## How the parts work together

```mermaid
graph TD
  U[Tap] --> S[screens and widgets]
  S --> F[state: fit]
  F --> S
  F --> ST[services/local_store: saves]
  F --> SV[other services]
  F --> M[models and catalog]
```

A screen calls a method on `fit`. The method changes a value, calls `_persist()` to save and `notifyListeners()` to redraw. A few features keep their own `ChangeNotifier` instead: `Guide` (tips and tour), `RunTracker`, `RunPhotos`, `Social` and `AppUpdater`.

## Where do I change...

| I want to change | Look in |
|---|---|
| A text | `l10n/app_en.arb` |
| A colour or font | `theme/` |
| The home page | `screens/home_screen.dart`. The main card is `widgets/home_bib.dart`, the one extra card is chosen in `state/home_extra_state.dart` |
| A drawing of an exercise | [`tools/figure`](../tools/figure/README.md) |
| Friends, groups and chat | `services/social/` and `screens/social/`, rules in [`firebase/`](../firebase/README.md) |
| What the app suggests today | `suggestedFocus` in `state/stats_state.dart`, `coach` in `state/wellness_state.dart` |
| The weekly splits | `models/split.dart` |
| Calorie plan rules | `models/energy_plan.dart`, described in [`docs/CALORIE_PLAN.md`](../docs/CALORIE_PLAN.md) |
| Reminder messages | `services/motivation_lines.dart` and `services/motivation.dart` |
| GPS accuracy | `services/run_tracker.dart` |
| A guide or a tip for new users | `catalog/guides.dart`, `catalog/tips.dart` |
| A medal | [`catalog/`](catalog/README.md#adding-a-medal) |
| A food | `assets/data/foods.tsv`, or `tools/indian_foods` for Indian dishes |
| The app version | `brand.dart` and `pubspec.yaml`, together. See [`docs/RELEASING.md`](../docs/RELEASING.md) |

## Pitfalls

- The Dart package is still called `gymmane`, and so are the phone channels (`gymmane/...`) and some file markers. Backups and shared files depend on some of them, so they stay. Users only see StrideLift.
- Do not compare days with `DateTime.now()`. The user can choose the hour a day starts. Use `todayDate()`, `dayOf()`, `atClock()` and `shiftDays()` from `models/day_clock.dart`.
