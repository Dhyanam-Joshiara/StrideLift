# Running plans

They are part of [Races](RACES.md), together with the programmes for Hyrox races and triathlons.

How the running features decide things. Everything is worked out on the phone, from your own runs. Nothing here is medical advice: if you are new to exercise, pregnant or living with a heart condition, check with your doctor first.

## The plans

| Goal | Weeks | Runs a week | Asked for before the start |
|---|---|---|---|
| Run 5 km without stopping | 9 | 3 | Nothing |
| A faster 5 km | 8 | 3 to 5 | A run of 5 km in the last month |
| 10 km | 10 | 3 to 5 | A run of 5 km |
| Half marathon | 12 | 3 to 5 | A run of 8 km |
| Marathon | 16 | 3 to 5 | A run of 12 km |

If the logged runs do not show that base, the app asks. "Not yet" leads to the next shorter goal.

**Beginner plan.** Nine steps from 8 x 1 min running with 90 s walking to 30 min in one go, always with 5 min of walking before and after. The running time grows with every step. Nothing moves by itself: after three runs the app suggests the next step, and any step can be repeated. Thirty minutes is close to 5 km for many people, not for everyone.

**Race plans.** Each week has a factor, 1 is the peak:

- Faster 5 km: .78 .84 .91 .68 .92 1 .74 .50
- 10 km: .70 .77 .84 .62 .86 .93 1 .72 .78 .45
- Half: .66 .72 .78 .58 .80 .87 .94 .68 .94 1 .72 .42
- Marathon: .62 .65 .70 .54 .74 .80 .86 .63 .88 .94 1 .72 .97 .78 .60 .38

Version 1.10.0 made the first weeks grow a little slower. The race dates and the biggest weeks stayed the same. All weeks are printed in [RACES.md](RACES.md).

Long run = peak x factor^1.3. Peak minutes for 3, 4 and 5 runs a week: faster 5 km 55, 60, 65. 10 km 65, 70, 80. Half 100, 100, 105. Marathon 160, 170, 180.
Easy run = easy peak x (.35 + .65 x factor), at least 25 min. Everything is rounded to 5 min.
Faster runs change between 1 min repeats, 8 to 10 min blocks and 3 min repeats. They are light in the easier weeks and in race week.

**Days.** Three runs: Tuesday faster, Thursday easy, Sunday long. Four add an easy Wednesday and a steady Friday. Five are Tuesday, Wednesday, Thursday, Saturday (slow) and Sunday. Every run can move to another weekday, for good or only this week. Runs that are done stay on their day, and past weeks stay as they were. With 3 runs a week the long run of the marathon is more than half of all running, so the app suggests 4. Plan weeks run from Monday to Sunday.

**Race date.** The race is always in the last week, with no run the day before and nothing hard close to it. More time than needed: the plan starts later. Less time: you join later in the plan, but only as far as your longest run of the last 30 days plus 10 percent allows (or the run asked for, at 7.5 minutes a kilometre). If the top weeks no longer fit, they are left out, the last weeks get smaller too, and the page says so. Under 4 weeks (faster 5 km and 10 km), 6 (half) or 10 (marathon) the app says it is too short and suggests a later date or a shorter goal. It can still be started.

## Together with lifting

The plan adds a run to the day, it never replaces a split, a routine or a day you picked yourself, and it leaves nothing behind when it ends. If you pick something else for a day without a run, that day has no run.

- A run on the planned day counts for it.
- A run one day before or after a planned run counts for it instead, when the day you ran had no run of its own and you ran at least 80% as long. The plan then says, for example, "Done on Wednesday".
- Any other run does not tick a day. A run before the plan's first day does not count.
- Missed runs are just open circles, called "Open".
- Illness or injury in the calendar moves that day's run to the next free day of the week as an easy run.
- Three such days in a week: without a race date the week is repeated. With one, the next week is 20% shorter and has no faster run.

## Careful with jumps

"Your longest run lately" is the longest of the last 30 days. The limit is 110% of it. The app compares it with today's planned minutes at your usual pace, and with the distance while you run. No earlier run, a beginner plan or a race day: no message.

## How hard was it

Rated runs give a training load of effort x minutes / 3, with effort 2, 3.5, 5, 7 or 9. Unrated runs keep the older formula, based on calories.

## Fastest times

For 400 m, 1, 1.5, 3, 5, 10, 15 km, half and marathon the app looks at every stretch of a run, between GPS points too. The clock keeps running during pauses, like in a race. The result is saved with the run.

- Runs saved before version 1.7 are worked out from the 500 stored points or the kilometre splits and are marked "about".
- Times more than 3% faster than the world record are ignored.
- 10% or more faster than your best so far is marked "To check". You can keep it or leave it out. Until then it does not count for medals or paces.

## Paces and likely race times

From the best effort between 1.5 km and a marathon in the last 90 days, v in m/min and t in min:

- VO2 = -4.6 + 0.182258 v + 0.000104 v²
- share = 0.8 + 0.1894393 e^(-0.012778 t) + 0.2989558 e^(-0.1932605 t)
- index = VO2 / share. Easy is 59 to 74% of it, comfortably hard 88%, fast repeats 97.5%.
- Likely time = T x (D2 / D1)^k, with k from 1.04 to 1.08, and 1.07 to 1.15 for the marathon. Only for longer distances.

If you only log easy runs, both will look slower than what you can do.

## Code

`lib/models/run_plan.dart` (plans), `best_efforts.dart` (times and paces), `run_details.dart` (laps, races, shoes), `lib/state/run_state.dart` (what is saved, under `running` in the backup and `run` in each workout).
