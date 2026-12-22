# server: run it on your own computer

A small Dart server that shows the app in a browser and keeps the data on your machine. Optional, and inherited from GymMane. Phones do not need it.

| Path | What it is |
|---|---|
| `bin/server.dart` | Starts it |
| `lib/src/config.dart` | Settings from environment variables such as `GYMMANE_SYNC` |
| `lib/src/server.dart` | Handles requests |
| `lib/src/state_store.dart` | Saves the data, with older versions |
| `lib/src/media_store.dart` | Saves photos |
| `lib/src/phone_sync.dart` | Merges with phones through a shared folder |
| `lib/src/pages.dart` | Simple pages, such as sign-in |
| `test/` | Its tests |

It uses `packages/sync` to merge, like the app does.

Setup guide: [`SELFHOST.md`](../SELFHOST.md). **Note:** the ready-made images and install scripts in that guide still fetch the original GymMane, not StrideLift. To run StrideLift, build the image yourself from the `Dockerfile` in the main folder. This part has not been tested since the fork.
