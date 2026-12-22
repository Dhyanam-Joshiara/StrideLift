# wear: installing on a watch

Scripts that put the APK on a Wear OS watch from a computer. The watch interface itself is in [`lib/wear`](../lib/wear/README.md).

| File | What it does |
|---|---|
| `install.sh`, `install.ps1` | Installs on the watch (Mac and Linux, Windows) |
| `sync.sh`, `sync.ps1` | Copies data between phone and watch over adb |

**These come from GymMane. The install scripts download the original GymMane and the sync scripts look for its package name**, so both need changing before they work with StrideLift. To install by hand, use `adb install` with our APK. They have not been tested with StrideLift. Guide: [`WEAR.md`](../WEAR.md).
