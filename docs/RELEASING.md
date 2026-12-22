# Releasing a new version

The app looks at the newest [GitHub release](https://github.com/Dhyanam-Joshiara/StrideLift/releases) once a day. Publishing a release is what offers an update to everyone.

## Every time

1. Raise the version in **both** `lib/brand.dart` (`1.4.0`) and `pubspec.yaml` (`1.4.0+6`). The number after `+` must always go up. A test checks that the versions match.
2. Commit and push to `main`, and wait for the checks to pass.
3. Create a release with the tag `v1.4.0`. Its description is shown in the app as "What's new", so write it for users.
4. Attach the two signed APKs with exactly these names:
   - `StrideLift-arm64-v8a.apk` (nearly every phone)
   - `StrideLift-armeabi-v7a.apk` (older phones)

## Letting GitHub do steps 3 and 4

Add two secrets once, under **Settings > Secrets and variables > Actions**:

| Secret | Value |
|---|---|
| `KEYSTORE_BASE64` | The signing key as text. In PowerShell: `[Convert]::ToBase64String([IO.File]::ReadAllBytes("stridelift-release.jks"))` |
| `KEYSTORE_PASSWORD` | `storePassword` from `key.properties` |

After that, pushing a tag builds, signs and publishes on its own:

```
git tag v1.4.0
git push origin v1.4.0
```

## How the app stays safe

- It only accepts files from this repository's releases, over a secure connection.
- It compares the download with the SHA-256 fingerprint GitHub publishes, and deletes it if they differ.
- Android refuses an update signed with another key. **Losing the key ends updates for everyone who has the app.**
- It never installs during a workout or a run, and Android always asks the user first.
- A copy installed from the Play Store does not update itself, because the Play Store does that.
