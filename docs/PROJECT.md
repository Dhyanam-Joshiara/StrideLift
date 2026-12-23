# Project log

The one place that says where StrideLift stands: what we are building, what was decided and why, what is still open, and what is waiting for a decision. Newest entries first in every list.

**How to use it:** the owner decides, the log remembers. Every bug, change and idea is written here first. Nothing is built until the owner has picked it.

## Now

| | |
|---|---|
| Newest published version | 1.7.0 (23 December 2026) |
| Being built | 1.8.0 |
| Language | English only. Other languages stay in the code, hidden |
| Goal | Track, motivate and grow better, for ordinary people |

## Version 1.8.0: what was asked for

| # | Wish | Status |
|---|---|---|
| 1 | A guide tour for Food, the + button, Progress and Profile, like the one on Home | In progress |
| 2 | More ingredients: masalas, salt, green chili, spice powders | In progress |
| 3 | Lower the weight inside the same set (10 kg x 8, then 8 kg x 4) | In progress |
| 4 | Body drawings in the middle and symmetric. Check the same everywhere else | In progress |
| 5 | Share picture where every muscle group has its own colour | In progress |
| 6 | Suggest an exercise for the part of a muscle that was missed, such as the back of the shoulder | In progress |
| 7 | Progress reports after a week, a month, 3, 6, 9 and 12 months | In progress |
| 8 | Hints for the next weight, based on last time, energy, sleep and rest | In progress |
| 9 | Data must survive uninstalling: automatic backups and an easy way back | In progress |
| 10 | Beginners are not offered a 20 kg barbell bench press | In progress |
| 11 | Hide the other languages, delete nothing | In progress |
| 12 | Afterwards: a full test as a new user, reported before anything is changed | Waiting for 1 to 11 |
| 13 | A list of good features from other open source apps | In progress |

## Decisions

| Date | Decision | Why |
|---|---|---|
| 23 Dec 2026 | Three quiet layers of backup: a file in `Documents/StrideLift`, Android's own backup, and "Keep app data" when uninstalling | A person lost everything by reinstalling. None of the three needs any setup |
| 23 Dec 2026 | The app always asks before it restores something | Bringing back the wrong data is as bad as losing it |
| 23 Dec 2026 | Weight and exercise hints are suggestions. Nothing changes without a tap | The person knows their body better than the app |
| 23 Dec 2026 | Missing data counts as unknown, not as bad | Many people log only their workouts |
| 23 Dec 2026 | English only until features and stability are finished | One language is faster to build and to check |
| 23 Dec 2026 | Findings are reported first, the owner picks | The owner decides what belongs in the app |
| 23 Dec 2026 | No website and no Windows version | StrideLift stays an Android app |
| 23 Dec 2026 | Before publishing, a tester uses the app as a new person | The first such test found 23 bugs that automated checks had missed |
| 23 Dec 2026 | Ideas from AGPL projects are used, their code is not | Licence rules. See [RESEARCH.md](RESEARCH.md) |
| 22 Dec 2026 | Updates come from GitHub releases, inside the app | Free, no server, no Play Store account needed |
| 22 Dec 2026 | Built on GymMane, GPL-3.0, with "Based on GymMane by InlitX" shown | A strong base, and its licence asks for this |
| 22 Dec 2026 | Data stays on the phone. No account, no ads, no server | Free for everyone, and private |

## Open issues

Found, but not decided or not solved yet.

| # | Kind | What | Since |
|---|---|---|---|
| O1 | Check | GPS runs, reminders, the rest alarm, the camera and Health Connect were never tested on a real phone by us. We only have automated tests and a browser | 1.0.0 |
| O2 | Check | The strength card on Progress was not seen by the tester | 1.7.0 |
| O3 | Change | "4 times a week" is already selected when a new person sets the weekly goal | 1.7.0 |
| O4 | Decision | Friends, groups and chat are written but switched off. They need a free Firebase project ([how](FRIENDS_SETUP.md)) and a minimum age | 1.6.0 |
| O5 | Check | Calorie values for kabaddi and kho kho are estimates from similar sports. The official table does not list them | 1.7.0 |
| O6 | Limit | Totals for running shoes start at 0. Earlier kilometres cannot be entered | 1.7.0 |
| O7 | Limit | Strava cannot be linked automatically without a server. The app exports a file instead ([details](RESEARCH.md#strava)) | 1.5.0 |

## Ideas waiting for a decision

The list from other open source projects is added here when it is ready.

## Progress so far

| Version | In one line |
|---|---|
| 1.7.0 | Easier for beginners, running plans, challenges, forgiving streaks, Indian sports, faster food logging |
| 1.6.1 | The update window comes to the user by itself |
| 1.6.0 | My plan, medals, tour, reminders, photos during runs, sharing. Friends written but off |
| 1.5.0 | Log any day, simpler Home, warm-up and cool-down, flexible workouts |
| 1.4.0 | 25 fixes after a review of the whole app |
| 1.3.0 and older | GPS runs, sleep, mood, own design, 112 Indian foods, updates inside the app |

Details are in the [changelog](CHANGELOG.md).

## How we work

1. The owner writes down wishes, or picks from the lists above.
2. The design is written here, together with the reason.
3. It is built in small parts, each with its own automated tests.
4. All tests run, and every main page is checked at three screen sizes.
5. A tester uses the app like a new person and writes down everything. The owner decides what is fixed.
6. The version is published by the owner. GitHub builds and signs it ([RELEASING.md](RELEASING.md)).
