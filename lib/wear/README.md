# lib/wear: the watch

A separate, smaller interface for Wear OS. The same APK runs on phone and watch; `main.dart` checks which one it is.

## Files

| File | What it does |
|---|---|
| `wear_app.dart` | The `MaterialApp` for the watch. |
| `wear_shell.dart` | All watch pages, the crown and the round layout. |
| `wear_weight_picker.dart` | Choosing a weight with the crown. |
| `wear_surfaces.dart` | Data for the tile and the watch face complication. |
| `wear_sync.dart` | Sends and merges data with the phone. |

Installing it on a watch is explained in [`WEAR.md`](../../WEAR.md). StrideLift has not been tested on a real watch yet.

## Adding a watch page

Add it in `wear_shell.dart` and keep it usable with the crown on a round screen.

## Pitfalls

The newest phone features (My plan, reminders, Friends, run photos) have no watch screens.
