# android: the Android side

The project that becomes the APK, and the Kotlin code for things Flutter cannot do alone.

| Path | What it is |
|---|---|
| `settings.gradle.kts`, `build.gradle.kts`, `gradle.properties` | Versions of the build tools |
| `app/build.gradle.kts` | Package id `com.stridelift.app`, Android 7.0 or newer, signing |
| `app/src/main/AndroidManifest.xml` | Permissions, widgets, services, icon variants |
| `app/src/main/kotlin/com/gymmane/app/` | Kotlin code, listed below |
| `app/src/main/res/` | Icons, widget layouts, native texts |
| `key.properties`, `app/*.jks` | Signing key. **Never commit these.** Git ignores them |

The Kotlin package keeps its old name, `com.gymmane.app`. Phones only see `com.stridelift.app`.

## Kotlin files

| File | What it does |
|---|---|
| `MainActivity` | Starts the app and connects the channels, including `gymmane/device` (installed health apps) |
| `GymManeApplication`, `GraphicsMode` | Start-up, and a safer renderer after graphics crashes |
| `LiveNotifier`, `LiveService` | Live workout notification with buttons |
| `HealthBridge` | Health Connect |
| `HeartBridge`, `StrapBridge`, `LibrePodsBridge` | Heart rate from the watch, a strap or earbuds |
| `VoiceBridge`, `SoundBridge` | Speech and notification sounds |
| `OwnBackupBridge` | Writes the automatic backups to Documents/StrideLift and opens the file picker there |
| `BackupBridge` | Reads and writes the backup folder the user chose |
| `UpdateBridge` | Opens the installer for a downloaded update |
| `ScanBridge`, `ScanActivity`, `CodeReader` | The barcode scanner with its camera page |
| `VideoBridge`, `StoryBridge` | Share videos, Instagram stories and pictures to chosen apps |
| `ShakeBridge` | Movement for the drink animations |
| `NfcBridge`, `QuickTiles` | NFC tags and Quick Settings tiles |
| `AppIconBridge` | Switches the launcher icon |
| `ThemedWidget` | Shared base of the widgets |
| `TodayWidgetProvider`, `WeekWidgetProvider`, `StatsWidgetProvider`, `HeatmapWidgetProvider`, `BodyWidgetProvider`, `MusclesWidgetProvider`, `NutritionWidgets` | Home screen widgets |
| `GymTileService`, `GymComplicationService`, `WearSurfaces`, `WearOngoing`, `WatchLinkBridge` | Wear OS tile, watch face, ongoing workout and the link to the phone |

GPS and Google sign-in come from Flutter packages, so there is no Kotlin for them here.

## Why the app asks for each permission

| Permission | Used for |
|---|---|
| Location | Recording runs. Asked when you start one |
| Foreground service | Recording and timers with the screen off |
| Internet | Checking for updates, a scanned barcode, the street map, Google Drive backup and Friends. The last four only if you use them |
| Camera | Scanning a barcode and taking photos |
| Install apps | Installing an update the user asked for |
| Notifications, exact alarms | Rest timer and reminders |
| Health Connect | Steps, sleep, heart rate and more, each one optional |
| Bluetooth | Heart rate strap and watch |
| NFC | Opening today's workout from a tag |

## Other apps the app looks for

Android hides other apps unless they are listed under `<queries>` in the manifest: Instagram, WhatsApp, Snapchat, Reddit, the health apps on the connect screen and a few helpers. Add a new one there as well as in the Dart list.

## Building

```
flutter build apk --release --target-platform android-arm64
```

To sign with the real key, put `key.properties` here and `stridelift-release.jks` in `app/`. Every update must use the same key, or phones refuse to install it. **If the key is lost, people cannot update.**
