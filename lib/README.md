# lib: the app

All the Dart code. `main.dart` starts everything; `brand.dart` holds the app name, version and links.

```
tap  ->  screens  ->  state (fit)  ->  services  ->  phone, files, Drive
              ^            |
              +-- redraw --+
```

| Folder | What is inside |
|---|---|
| [`app/`](app/README.md) | The shell: which screen shows, bottom bar, app start and leave |
| [`screens/`](screens/README.md) | Full pages and their sheets |
| [`widgets/`](widgets/README.md) | Pieces shared by several pages |
| [`state/`](state/README.md) | Everything the app knows, in one object called `fit` |
| [`models/`](models/README.md) | Plain data classes |
| [`services/`](services/README.md) | GPS, files, backup, sound, health, notifications |
| [`catalog/`](catalog/README.md) | Built-in exercises, programmes, body drawings, medals |
| [`l10n/`](l10n/README.md) | Texts in 22 languages |
| [`theme/`](theme/README.md) | Colours and text styles |
| [`wear/`](wear/README.md) | The watch interface |

## Where do I change...

| I want to change | Look in |
|---|---|
| A text | `l10n/app_en.arb` |
| A colour or font | `theme/` |
| The home page | `screens/home_screen.dart`, cards in `widgets/today_cards.dart` |
| What the app suggests today | `suggestedFocus` in `state/stats_state.dart`, `coach` in `state/wellness_state.dart` |
| The weekly splits | `models/split.dart` |
| GPS accuracy | `services/run_tracker.dart` |
| A food | `assets/data/foods.tsv`, or `tools/indian_foods` for Indian dishes |
| The app version | `brand.dart` and `pubspec.yaml`, together |

## Names

The Dart package is still called `gymmane`, and so are the phone channels (`gymmane/...`) and some file markers. Backups and shared files depend on some of them, so they stay. Users only see StrideLift.
