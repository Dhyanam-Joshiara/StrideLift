# lib/screens/social: friends, groups and chat pages

The pages of the Friends feature. The tile on Home shows on Android only, see [`services/social/`](../../services/social/README.md).

## Files

| File | What it does |
|---|---|
| `friends_screen.dart` | The main Friends page: the race, then the feed, or friends and groups |
| `social_join.dart` | Joining: a page that shows what it is, then name, colour, age, what to share, backup, and the reason when it fails |
| `social_home.dart` | What the rest of the app shows: the card on Home, the button at the top, the card after a workout, and the backup to the same account |
| `social_feed.dart` | The feed, a post, and writing one |
| `social_group_screen.dart` | One group: members, ranking and challenges |
| `social_chat_screen.dart` | A chat with a friend or a group |
| `social_sheets.dart` | Sheets to add a friend, make or join a group, cheers, menus and settings |
| `social_parts.dart` | Shared pieces: avatar, badges, leaderboard, code card, and `goFriends()` |

## How the parts work together

The screens read `Social.instance` and redraw when it changes. The routes are `friends`, `friend-group` and `friend-chat` in `lib/app/app_shell.dart`. The Friends tile on Home appears only if `Social.instance.available`.

## Adding something

Put the logic in `services/social`, the piece that two pages share in `social_parts.dart`, and texts in `lib/l10n/app_en.arb`.

## Pitfalls

Anything from another person (names, messages) can be long or rude. Keep block and report reachable, and check layouts with long names.
