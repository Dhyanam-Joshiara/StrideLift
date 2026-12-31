# lib/services/social: friends, groups and chat

The code that talks to Firebase for friends, groups, challenges and chat, over plain web requests with no Firebase package. It works only on Android, does nothing before someone joins, and needs the three values in [`lib/social_config.dart`](../../social_config.dart). `kSocialChat` there switches chat off for everyone; cheers then get a page of their own.

## Files

| File | What it does |
|---|---|
| `social.dart` | `Social.instance`, the one object screens use: joining, saved state, what you share, uploading your weekly numbers, leaving. The three files below are parts of it |
| `social_people.dart` | Adding friends by code, requests, cheers, blocking, reporting |
| `social_groups.dart` | Groups, invite codes, members, challenges |
| `social_chat.dart` | Chat rooms: sending, and asking for new messages on a timer that slows down when quiet |
| `social_auth.dart` | Google sign-in and the Firebase login tokens. If Google gives no answer, `answered()` ends the wait and a second way takes over |
| `social_db.dart` | A small client for the Firestore web interface |
| `social_models.dart` | Friends, groups, messages, limits and friend codes |
| `social_stats.dart` | The numbers you can share: workouts, minutes, km, streak, medals |
| `social_feed.dart` | The feed: reading posts of friends, posting, claps, deleting, and old posts that go away |
| `social_post.dart` | One post, and how a workout becomes one |
| `post_photo.dart` | Makes a photo small, removes its place, and keeps loaded photos on the phone |
| `social_stand.dart` | Who is where this week: place, distance to the next one, and which lanes to show |
| `social_error.dart` | The kinds of problem, so screens can say something useful |

## How it works

```mermaid
graph LR
  UI[screens/social] --> S[Social]
  S --> A[social_auth] --> G[Google sign-in]
  S --> D[social_db] --> FS[(Firestore)]
  S --> FIT[social_stats reads fit]
  R[firestore.rules] -. allows or refuses .-> FS
```

Setup: [`docs/FRIENDS_SETUP.md`](../../../docs/FRIENDS_SETUP.md). Rules: [`firebase/`](../../../firebase/README.md). Tests: `test/social_test.dart` and `test/social_e2e_test.dart`.

## Adding something

1. Add the field or collection here and to `firebase/firestore.rules`. The rules refuse anything they do not list.
2. Add a rules test in `firebase/test/rules.test.js`.
3. Publish the rules before releasing the app that needs them.

## Pitfalls

- Limits such as 50 friends, 5 groups, 20 members and 500 characters are in `social_models.dart`; several are also in the rules. Change both.
- Each read costs part of the free daily quota. Do not poll more often than needed.
- There are no push notifications for messages.
