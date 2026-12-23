# Other projects we looked at

Checked in December 2026. A licence decides what we may do: StrideLift is GPL-3.0, so MIT, Apache-2.0, Unlicense and GPL-3.0 code can be added, with credit. A project with **no licence** may not be copied at all, even when it is public.

## Used in StrideLift

| Project | Licence | What we took |
|---|---|---|
| [GymMane](https://github.com/InlitX/GymMane) | GPL-3.0 with an attribution term | The base of the app |
| [health-app](https://github.com/shivamjaiswal011/health-app) | MIT | The method for working out Indian dishes from recipes, and about 25 starting recipes. The idea of a food tab and tappable tiles on the home page |

## Ideas only, no code

| Project | Licence | Idea |
|---|---|---|
| [openathlete](https://github.com/openathleteorg/openathlete) | AGPL-3.0 | Training load |
| [Leafit](https://github.com/So1uv/Leafit) | GPL-3.0 | Guided intervals, and a home page with few blocks |
| [openGym](https://github.com/DuarteSantos8/openGym) | AGPL-3.0 | Choosing between splits, logging a past workout, calendars with dates, changing the plan of one date, repeating a workout. Its exercise animations have a separate licence and must not be used |
| [Plate](https://github.com/acara-app/plate) | O'Saasy, not open source in the usual sense | Food, sleep and mood in one place |

## What each project gave us in 1.7.0

We read all of them again in December 2026 and wrote everything ourselves.

| Project | Ideas now in StrideLift |
|---|---|
| openGym | A session that fits your time, streaks with rest passes, monthly goals, records in words, exercises you did not get to, "still training?", form videos, strength levels |
| openathlete | Running plans, goal race, warning before big jumps, effort rating, exact best times, training paces, interval results, shoes |
| Leafit | Personal challenges, water and bedtime reminders, sleep summary, shopping list |
| health-app | "What we noticed", calorie goals that keep their history |
| Plate | Meal photo and note without counting, check for a wrong unit |

## Looked at for 1.9.0

A list of ideas from other apps, and which ones were picked, is in the [project log](PROJECT.md#ideas-waiting-for-a-decision).

## Good candidates for later

| Project | Licence | What it could bring |
|---|---|---|
| [OpenNutriTracker](https://github.com/simonoppowa/OpenNutriTracker) | GPL-3.0, also Flutter | Barcode scanning with Open Food Facts. The best fit of all, but it needs the internet for each new product |
| [free-exercise-db](https://github.com/yuhonas/free-exercise-db) | Unlicense | 800+ exercises with photos. We have 515, so mostly for filling gaps |
| [Loop Habit Tracker](https://github.com/iSoron/uhabits) | GPL-3.0 | Ideas for habits and streaks |

## Looked at and left out

| Project | Why |
|---|---|
| [ifct2017](https://github.com/nodef/ifct2017) | India's official food tables, but AGPL-3.0, and raw ingredients rather than dishes |
| [open-nutrition-engine](https://github.com/suryachalla/open-nutrition-engine) | 5,000 Indian foods, but no licence |
| [x-diet-z](https://github.com/mohitkrnwd02-png/x-diet-z) | Built on the same official tables, and its AI needs a paid key |
| Split planners found by search | No licence. Ours was written from scratch |
| [TrackNetV3](https://github.com/qaz812345/TrackNetV3) and similar badminton projects | They analyse match videos on a powerful computer, not on a phone |

## Strava

Looked into in December 2026. An automatic link is possible but does not fit a free app without a server:

- Strava's sign-in needs a secret key at every login. Inside an app that anyone can download, that key is not secret, so it needs a server. openGym and openathlete both keep it on one.
- According to several developer sites, the developer needs a paid Strava subscription since June 2026, and a new app may connect one athlete, or ten without a review. We could not open Strava's own pages to confirm this.
- Strava writes to Health Connect, but we found no sign that it reads workouts from it.

So StrideLift exports a file that Strava accepts: GPX with the route for runs and rides, FIT with the sets for lifting.
