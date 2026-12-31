# Friends setup

Done once by whoever publishes the app. It takes about 20 minutes, is free and needs no card. Until the three values in step 5 are filled in, the app shows nothing about friends. For StrideLift they are filled in since 1.14.0.

Use the Google Cloud project from [DRIVE_SETUP.md](DRIVE_SETUP.md) (`StrideLift`) if you have one.

## 1. Turn the project into a Firebase project

1. Open <https://console.firebase.google.com> with the same Google account.
2. Press **Create a project**, then **Add Firebase to Google Cloud project**, and pick `StrideLift`.
3. If it asks for a plan, keep **Spark** (free). Google Analytics is not needed, switch it off.

## 2. Turn on Google sign-in

1. Open **Authentication** and press **Get started**.
2. Under **Sign-in method**, pick **Google**, switch it on, choose your support email and press **Save**. Leave every other method off.
3. Open **Google** again and unfold **Web SDK configuration**. Copy the **Web client ID** (it ends in `.apps.googleusercontent.com`). You do not need the secret, and it must never go into the app.

4. **Register the app with Google.** Open <https://console.cloud.google.com/apis/credentials> and look under **OAuth 2.0 Client IDs**. There must be one of type **Android** with the package name `com.stridelift.app` and the fingerprint (SHA-1) of your signing key. If it is missing, press **Create credentials > OAuth client ID > Android** and fill in both. Without it people can pick an account, but the sign-in never finishes. New entries can take from minutes to a few hours to work.
5. Under [Audience](https://console.cloud.google.com/auth/audience) the status must be **In production**, otherwise only test users can sign in.

## 3. Create the database

1. Open **Firestore Database** and press **Create database**.
2. Choose **Standard edition**, keep the name `(default)`, and pick a place near your users, for example `asia-south1` (Mumbai). The place cannot be changed later.
3. Choose **production mode**. It stays locked until step 4.

## 4. Put the safety rules in place

The rules decide who may read and write what. **Never run the app with "test mode" rules.**

By hand: open **Firestore Database > Rules**, delete what is there, paste everything from [`firebase/firestore.rules`](../firebase/firestore.rules) and press **Publish**.

Or with PowerShell, from the project folder (needs [Node.js](https://nodejs.org)). Replace `YOUR_PROJECT_ID`:

```powershell
npx firebase-tools login
npx firebase-tools deploy --only firestore --config firebase/firebase.json --project YOUR_PROJECT_ID
```

Do this again each time `firestore.rules` changes, before you publish the app version that needs it.

## 5. Copy the three values

Open `lib/social_config.dart` and fill in:

| Constant | Where to find it |
|---|---|
| `kSocialProject` | Firebase, gear icon, **Project settings > General > Project ID** |
| `kSocialApiKey` | <https://console.cloud.google.com/apis/credentials>, the **Browser key** that Firebase made. If there is none, press **Create credentials > API key** |
| `kSocialWebClient` | The Web client ID from step 2 |

These values are public by design and may be in the code. The rules protect the data, not the key.

## 6. Limit the key

1. On the same credentials page, open the key.
2. Under **API restrictions**, choose **Restrict key** and tick only **Identity Toolkit API** and **Token Service API**.
3. Leave **Application restrictions** on **None**. The app calls Google directly, so an Android limit would block it.

## 7. Check it

1. Build and install the app, signed with the same key as your releases.
2. Open **Friends** (top of Home) and join on two phones with two Google accounts.
3. Add each other with the code, send a message, block, unblock, and delete one account.

If it says "Friends is not set up correctly yet", check the three values, step 2 and step 6. If sign-in closes right away, or keeps turning after you picked an account (1.14.0), the Android client of step 2 is missing or has another fingerprint.

## Changed rules

| Version | What to do |
|---|---|
| 1.15.0 | Posts and photos: publish `firebase/firestore.rules` again **before** the release. Without it the app works, but posting fails and the feed stays empty |

## What the free plan allows

| Per day | Free limit |
|---|---|
| Reads | 50,000 |
| Writes | 20,000 |
| Deletes | 20,000 |
| Storage in total | 1 GB |

Checking the rules also costs reads, so a refresh with ten friends is roughly 30 reads. An open chat asks every 5 seconds and slows down to every 30 seconds when it is quiet, which is a few hundred reads an hour. That is enough for a few hundred people who use it daily. When the limit is reached, Google refuses calls until midnight Pacific time, and the app says that Friends is very busy. Nobody is charged.

A photo in a post takes up to 270 KB of the storage and goes away after 30 days. That is room for about 4,000 photos at the same time.

There are no notifications for new messages: they need the paid plan. Messages arrive when the app is open.

## Looking after it

- **Read reports**: Firebase, **Firestore Database > reports**. `who` is the reported person, `by` the sender, `place` the chat or group. Look at least once a week. Reports are only written by the app, never shown in it.
- **Remove someone**: **Authentication > Users**, find the id from `who`, then **Disable account**. Their app stops working within an hour. Delete `users/ID` to remove their numbers, and the document in `codes` that holds their id.
- You can read messages in the console, and the join page says so. Only do it when something is reported.
- Numbers come from each phone, so someone determined can send wrong ones. The rules only refuse impossible values.
- A report's `text` is sent by the person who reports, so it can be made up. Look at the real message under `place` before you remove anyone.
- The free limits are shared by everyone. One person with a self-made program can use them up, and Friends then rests until the next day. Disable that account. Firebase App Check is the stronger answer if it keeps happening.
- Anyone with a group code can join, without a yes from the owner. The owner can remove people, which also changes the code.
- People tick that they are 16 or older, and nobody whose profile has a lower age can join (`kSocialAge` in `lib/services/social/social_models.dart`). India asks for a parent's consent under 18 (DPDP Act). Sort this out before you offer Friends to 16 and 17-year-olds beyond your own circle.
- `kSocialChat` in `lib/social_config.dart` switches chat off for everyone with the next version. Leaderboards, groups and cheers stay, and received cheers get their own page.
- If you put the app on the Play Store, declare the data that Friends collects (name, email for sign-in, messages, fitness numbers), give a web address where people can ask for deletion, and link a privacy policy.

## Test the rules

Needs Node.js and Java 25 or newer. In `firebase/test`:

```powershell
npm install
npm test
```

To run the app code against the same emulators, start them with `npm run emulators` and, in the project folder, run `flutter test test/social_e2e_test.dart`. Without emulators that test skips itself.
