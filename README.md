# StrideLift

<img src="docs/icon.png" width="96" alt="StrideLift logo" />

A free Android app that keeps lifting, running, food, sleep and mood in one place, and tells you what to train today.

**Based on GymMane by InlitX.** StrideLift is a modified version of [GymMane](https://github.com/InlitX/GymMane), changed from December 2026 onwards. Most of the gym and food tracking is their work.

## What StrideLift adds

- **GPS tracking** for runs, walks, hikes and rides: live distance, pace, kilometre splits, route and a crash-safe recording that survives the app being closed
- **Guided intervals**: four run plans you can adjust, with spoken cues that work with the screen off
- **Training load**: fitness against fatigue, so you can see when you are building up too fast
- **Other sports**, logged with time and distance, with calories estimated from your weight
- **Sleep and mood** logs with trends
- **Today's coach**: suggests train, go easy or rest from your sleep, mood, recent training and running load, and says why
- **Your own split**: two muscles a day, push pull legs, upper lower, full body or your own mix with runs and badminton. Any day can be changed on the day, and a missed workout moves to the next free day
- **Log anything for any day**: one + button for workouts, food, water, sleep, mood and weight, today or in the past
- **Warm-up and cool-down** matched to the muscles you train
- **112 Indian foods** with katori and per-piece portions, from roti and dal to dosa and jalebi, with Hindi names
- **Google Drive backup** to your own account, in a folder only this app can open

## Install

Download `StrideLift-arm64-v8a.apk` from the [newest release](https://github.com/Dhyanam-Joshiara/StrideLift/releases/latest) and open it on your phone. After that, the app offers updates itself.

## What comes from GymMane

- 500+ exercises with animations, a body map, routines, weekly plans, progression and personal records
- Food, calories, protein, water and supplements, with 500+ foods included
- Bodyweight, measurements, progress photos, steps and heart rate through Health Connect
- Import from Strong, Hevy, FitNotes, Garmin and others, and CSV, PDF and zip export

## Your data

Everything is stored on the phone. There is no StrideLift account and no StrideLift server. If you turn on Google Drive backup, a copy goes to your own Drive and nowhere else. Once a day the app asks GitHub whether a newer version exists. That sends nothing about you, and you can turn it off under About.

## Find your way around

Every folder has its own README.

| Folder | What is inside |
|---|---|
| [`lib/`](lib/README.md) | The app: screens, state, services. **Start here** |
| [`assets/`](assets/README.md) | Pictures, sounds, fonts, the food list |
| [`test/`](test/README.md) | Automated checks |
| [`tools/`](tools/README.md) | Scripts that prepare foods and drawings |
| [`android/`](android/README.md) | Android project, permissions, signing |
| [`docs/`](docs/README.md) | Design, Google Drive setup, research |
| [`packages/sync/`](packages/sync/README.md) | Merging data from two devices |
| [`wear/`](wear/README.md), [`ios/`](ios/README.md) | Watch and iPhone, not tested yet |
| [`web/`](web/README.md), [`server/`](server/README.md), [`selfhost/`](selfhost/README.md), [`mcp/`](mcp/README.md) | Optional extras from GymMane, not tested yet |

## Build it

Needs Flutter 3.41.9 and Java 17 or newer.

```
flutter pub get
flutter test
flutter build apk --release --target-platform android-arm64
```

Without `android/key.properties` the APK is signed with the debug key. Google Drive backup only works in builds signed with a key you registered. See [docs/DRIVE_SETUP.md](docs/DRIVE_SETUP.md).

## Licence

Code is [GPL-3.0-only](LICENSE) with GymMane's [attribution term](ADDITIONAL_TERMS.md): any app built on this must be open source and show "Based on GymMane by InlitX". Exercise art is CC BY-SA 4.0. See [CREDITS.md](CREDITS.md).
