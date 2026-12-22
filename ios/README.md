# ios: the iPhone side

Inherited from GymMane. **StrideLift has not been built or tested on an iPhone.** Building needs a Mac with Xcode and an Apple developer account.

| Path | What it is |
|---|---|
| `Runner/` | The app itself |
| `GymManeWidgets/` | Home screen widgets and the live activity on the lock screen |
| `Shared/` | Data passed between the app and the live activity |
| `RunnerTests/` | Native tests |
| `Podfile` | Native packages |

Still to do before an iPhone release: rename the app and its bundle id, replace the icons, add the location texts to `Info.plist`, and set up Google sign-in for iOS.
