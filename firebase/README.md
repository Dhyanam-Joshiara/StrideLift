# firebase: rules for friends and chat

The settings for the free Firebase project behind Friends. The rest of the app works fully without it. In use since 1.14.0.

## Files

| File | What it does |
|---|---|
| `firestore.rules` | Who may read and write what: numbers, codes, friendships, posts with photos, chats, groups. This is what protects people's data |
| `firestore.indexes.json` | Turns off indexing for message and report text |
| `firebase.json` | Points the Firebase tool at the two files above and sets the local emulators |
| `test/rules.test.js` | Tests for the rules |
| `test/package.json` | Commands to run the tests and emulators |

## How it fits

```mermaid
graph LR
  App[lib/services/social] -->|signed in with Google| DB[(Firestore)]
  Rules[firestore.rules] -->|check every request| DB
```

Setup and publishing: [`docs/FRIENDS_SETUP.md`](../docs/FRIENDS_SETUP.md).

## Testing

Needs Node.js and Java 25 or newer. In `firebase/test`:

```
npm install
npm test
```

## Changing the rules

Change `firestore.rules`, add a test, run it, then publish before releasing an app that depends on the change.

## Pitfalls

- **Never use "test mode" rules** on the real project.
- `node_modules` in `test/` must not be committed.
