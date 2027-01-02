# Releasing a new version

The app looks at the newest [GitHub release](https://github.com/Dhyanam-Joshiara/StrideLift/releases) every time it is opened. Publishing a release is what offers an update to everyone.

## Every time

1. Raise the version in **both** `lib/brand.dart` (`1.6.0`) and `pubspec.yaml` (`1.6.0+8`). The number after `+` must always go up. A test checks that the versions match.
2. Does something new need explaining? Add steps to a guide in `lib/catalog/guides.dart`. Add at least one tip for new users to `lib/catalog/tips.dart` with `since:` set to the new version. If there is truly nothing to say, add the version to `kVersionsWithoutTips`. `test/tips_test.dart` fails otherwise.
3. Add a section to [`CHANGELOG.md`](CHANGELOG.md) in plain words.
4. Update the READMEs and screenshots if what people see has changed ([`screenshots/`](screenshots/README.md)).
5. If `firebase/firestore.rules` changed and Friends is on, publish the rules first ([`FRIENDS_SETUP.md`](FRIENDS_SETUP.md)).
6. Open a pull request to `main`, wait for the checks to pass, and **merge it before the release**. GitHub builds the release from `main`. Without the merge it would build the old app, as happened with 1.15.0. `tools/check_tag.sh` stops such a release within seconds.
7. Create a release with the tag, for example `v1.6.0`. Its description is shown in the app as "What's new", so write it for users.
8. Attach the two signed APKs with exactly these names:
   - `StrideLift-arm64-v8a.apk` (nearly every phone)
   - `StrideLift-armeabi-v7a.apk` (older phones)

The build also attaches `update.json`, made by `tools/update_file.sh`. The app reads that small file first and asks the GitHub API only when it is missing.

A release without the APKs offers nothing to users, and the download link in the README stops working until they are attached.

**Old tags from GymMane.** A clone that fetched the `upstream` remote has GymMane's tags, including ones such as `v1.6.0` that point at GymMane code. Check with `git log -1 v1.6.0` before tagging. If it shows a GymMane commit, run `git tag -d v1.6.0` first, then tag your own commit.

## Letting GitHub do steps 7 and 8

Add two secrets once, under **Settings > Secrets and variables > Actions**:

| Secret | Value |
|---|---|
| `KEYSTORE_BASE64` | The signing key as text. In PowerShell: `[Convert]::ToBase64String([IO.File]::ReadAllBytes("stridelift-release.jks"))` |
| `KEYSTORE_PASSWORD` | `storePassword` from `key.properties` |

After that, pushing a tag runs the checks, builds, signs and publishes (steps 7 and 8):

```
git tag v1.6.0
git push origin v1.6.0
```

Or merge and publish in one go, in PowerShell. The second line runs only if the merge worked:

```powershell
& "C:\Program Files\GitHub CLI\gh.exe" pr merge 30 --repo Dhyanam-Joshiara/StrideLift --squash
if ($LASTEXITCODE -eq 0) { & "C:\Program Files\GitHub CLI\gh.exe" release create v1.6.0 --repo Dhyanam-Joshiara/StrideLift --target main --title "StrideLift 1.6.0" --notes "What is new, in plain words" }
```

The files are attached about 25 minutes later. Check that the version inside is the new one.

## How the app stays safe

- It only accepts files from this repository's releases, over a secure connection.
- It compares the download with the SHA-256 fingerprint GitHub publishes, and deletes it if they differ.
- Android refuses an update signed with another key. **Losing the key ends updates for everyone who has the app.**
- It never installs during a workout or a run, and Android always asks the user first.
- A copy installed from the Play Store does not update itself, because the Play Store does that.
