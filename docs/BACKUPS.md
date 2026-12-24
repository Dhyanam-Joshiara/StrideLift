# Backups: how your data stays safe

The app keeps copies of your data by itself. There is nothing to set up. You can see and control everything in Settings › Data & backup › Backups.

## Three quiet layers

| | Where the copy is | When it is made | Needs |
|---|---|---|---|
| 1. Files on your phone | `Documents/StrideLift` | Once a day when something changed, and after each workout | Nothing on Android 10 or newer. One yes on Android 7 to 9 |
| 2. Android's own backup | Your Google account, locked with your screen lock | By Android, usually at night on Wi-Fi | Android 9 or newer, backup turned on in the phone's settings, and a screen lock |
| 3. "Keep app data" | Stays inside the phone | When you remove the app and tick that box | Android 10 or newer. Some phones may not show the box |

The app saves when you leave it or a few seconds after a workout is saved. It never saves during a workout, a run or a sauna timer. The work happens in the background, so the screen does not wait for it.

## What is in a copy

Everything you logged: workouts, runs and routes, routines, plans, records, medals, challenges, food, water, supplements, sleep, mood, weight, measurements, notes, places, gym passes, your profile and your settings.

**Photos and videos** are bigger, so they are treated differently:

- 8 MB or less in total: they are inside the normal file. One file has everything.
- More than 8 MB: they go once a week into a second file, `StrideLift-photos-<date>.zip`. It also has your data from that day. The daily files stay small.
- That second file holds up to 300 MB. The biggest videos are left out first, and the page says how many. "Share a copy" always has all of them.
- The copy for Android (layer 2) never has photos.

You can switch photos off, or switch backups off completely. Switching off also removes the file that Android would copy. An older copy in your Google account can stay there until Android replaces it. You can delete it in Google Drive, under Backups.

## How many files are kept

- The last 5 copies.
- The newest copy of each month, for the last 6 months.
- The last 2 photo files.
- Files from before you deleted everything, or before you brought data back, are never removed by the app.

A new file is written under a hidden name first, read back and compared. Only then does it get its real name, and only then are old files removed. A broken save never replaces a good copy.

## If you remove the app and install it again

1. If Android has a copy, the first page says "Welcome back" and shows what was found, for example "43 workouts, 120 meals". You choose **Bring it back** or **Start new**. If you start new, the found copy is kept and you can still use it later.
2. If not, tap **Used StrideLift before? Bring my data back** on the first page. Your phone's files open, usually already in `Documents/StrideLift`. Choose the newest file.
3. If you have a photo file too, open Settings › Backups afterwards and tap the line about missing photos.

Why does the app not simply read the files again? Since Android 10 a newly installed app may only see files it made itself. After a reinstall Android treats it as a new app, so you have to point at the file once. That is a rule of Android which no app can go around without asking for access to all your files.

## On a new phone

- Set up the new phone from the old one, or from your Google account: Android can bring the copy along, and the app offers it at the first start.
- Or tap **Share a copy** on the old phone, send the file to yourself, and choose it on the new phone.
- Or use Google Drive backup in Settings, if you connected it.

## Bringing data back is careful

- The whole file is checked first. A damaged file, a file from another app, a copy in a newer format or a full phone changes nothing. Each of these has its own sentence with a warning sign, says that nothing was changed and says what to do next. This is the same for a copy brought back from Backups and for a file picked with Import backup.
- It always asks before it replaces anything, and shows what is in the copy.
- What is in the app now is saved as its own copy first. If that is not possible, nothing is replaced.
- It replaces. It never mixes two sets of data.

## If something goes wrong

If saving has failed for 7 days although your data changed, the Backups page says so, and Home shows one line once. A full phone is the usual reason.

## What is not saved

- Google Drive and Friends sign-in, chats kept on the phone, and messages from Friends.
- The health question in the food plan. That answer stays on the phone on purpose.
- Permissions, the watch link, notification sounds, widgets on your home screen and the app icon you picked.
- A workout that is still running.

## Privacy

- The files in `Documents/StrideLift` are normal zip files without a password. Anyone who can open the files on your phone can read them, and so can apps you gave access to all files. They hold health data, gym pass codes and, if switched on, your photos. Photos inside the zip do not show up in the gallery.
- If you use a program that uploads your Documents folder, these files go along.
- Android's copy leaves the phone only when it can be locked with your screen lock. StrideLift tells Android to take one folder with one small data file and nothing else. No sign-in, no key and no other app setting is in it.
- We have no server and never see any of this.

## Works together with

- **Copies in your own folder** (for Syncthing or Nextcloud) and **Google Drive backup** keep working as before. If your own folder already has the newest data, the app does not write the same thing again to `Documents/StrideLift`.

## What we checked, and what needs a real phone

Read in Google's documentation and in Android's source code:

- Files an app adds to `Documents` need no permission from Android 10 on and stay after the app is removed. After a reinstall they no longer belong to the app.
- Android puts its own backup back "whenever the app is installed", before the first start. The source starts this for every new install, without looking at whether it came from the Play Store or from a file. The signing key must be the same.
- If a backup rule file has no section for moving to a new phone, Android copies everything. So both sections are there and name only one folder.

Not tried on a phone yet:

- That Google's backup really accepts and returns the copy when the app was installed from a file. The rules allow it, but Google's part is not public.
- How each phone maker shows "Keep app data", and whether its file picker opens in the right folder. If not, go to Documents, then StrideLift.
- Moving to a new phone with the makers' own tools, such as Samsung Smart Switch.

Sources: [Auto Backup](https://developer.android.com/identity/data/autobackup), [Media in shared storage](https://developer.android.com/training/data-storage/shared/media), [Documents and files](https://developer.android.com/training/data-storage/shared/documents-files), [application element](https://developer.android.com/guide/topics/manifest/application-element), and the Android sources of `FullBackup`, `InstallPackageHelper` and `MediaProvider`.

## For developers

- Rules and numbers: `lib/models/backup_rules.dart`. Saving and bringing back: `lib/services/own_backup.dart` and `own_backup_pack.dart`. Android side: `OwnBackupBridge.kt`, `res/xml/data_extraction_rules.xml`, `res/xml/backup_rules.xml` (Android 7 and 8: nothing) and `res/xml-v28/backup_rules.xml`.
- `about.json` in each zip has the format number (`v`), the app version, the date and the names of photos that were left out. Raise `kBackupFormat` only when older apps must not open the file.
- A new field in `FitState.toJson` makes `test/own_backup_test.dart` fail until the field is in its sample. That is how we notice a field that would be lost.
- Try it with a cable: `adb shell bmgr backupnow com.stridelift.app`, then uninstall, install and start.
