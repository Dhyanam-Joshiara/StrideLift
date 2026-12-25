# Cycle: how it works

A page for logging periods and seeing the cycle phases. It is off until somebody switches it on. People whose profile says woman are asked once on Home. Everybody else finds it in Settings > Home. The code is in `lib/models/cycle.dart` (the rules), `lib/state/cycle_state.dart` (saving) and `lib/screens/cycle_screen.dart` with `lib/widgets/cycle_*.dart`.

**Estimates only. They cannot be used to avoid or plan a pregnancy.** The page says so under every estimate.

## The situation decides

| Answer | What the app does |
|---|---|
| Natural cycle, copper coil | Estimates phases and the next period |
| Irregular cycle | The same, but only after three full cycles |
| Hormonal birth control, pregnancy or a birth not long ago, around menopause | No phases, no ovulation, no dates. Only bleeding and how you feel, and the page says why |

The answer can be changed at any time. Cycles from before or during hormonal birth control or a pregnancy do not count afterwards. A wrong tap that is put right within 7 days changes nothing.

## The phases

| Phase | Days |
|---|---|
| Period | From the first day of bleeding to the last. Doctors count it as the start of the follicular phase |
| Follicular | After the period, until ovulation |
| Ovulation (estimate) | Counted back 13 to 15 days from the earliest and the latest expected period. At least five days, more when cycles vary |
| Luteal | After that, until the next period. The last 7 days are marked as PMS days |

Ovulation is counted back from the next period, not forward to "day 14". With a cycle of 21 days that is about day 8, with 35 days about day 22. The lap, the text, the calendar and the screen reader all show the same days. A cycle of about 28 days that varies by a day gives five days, with only a typed length it is eleven. Days with a period never count as ovulation.

For cycles that are over, the app uses their real length: 12 to 16 days before the next period.

## The lap

The top of the page shows one cycle as a lap on a running track. It starts in the middle at the top and goes clockwise. Each part is as long as its phase, with gaps between them and the four names below. The white dot is today, with the day in it. When a period is later than expected, the dot waits at the end of the lap. Without a known start the lap is empty and asks for it. With hormonal birth control, pregnancy or menopause there is no lap. The calendar button jumps to the calendar below.

## The next period

- The usual length is the middle value (median) of the last six cycles. The range goes from the shortest to the longest of them, and at least one day to each side.
- With one or two cycles the range gets 3 more days on each side. With only a typed length it is 4 days on each side.
- No date when nothing is known, or when the range would be wider than 14 days ("Your cycles vary a lot").
- Gaps under 15 or over 60 days are not used. Most often a period was not logged.
- After the range the page says "Later than expected", with the old estimate and nothing else. A month later it stops estimating until the next period is logged.
- Only the next period is shown, not a row of months.

## Logging

- One tap for "Period started" and "Period ended", for flow and for each feeling. Every past day can be added, changed or removed.
- **No end logged:** the app takes the person's usual length and shows those days pale. It asks "Has your period ended?" with the likely day, another day, or "Still going" (then it waits two days). After three weeks it no longer asks. A guessed end never counts as a long period.
- **Two starts within 7 days** are one period. A start a few days before a logged one moves it. "Undo" is on every message.
- In the calendar logged days are filled, estimated days are pale with a line around them. Ovulation has its own sign. Phases always have a word and a shape, never only a colour.
- Days are saved as plain dates, so travel, clock changes and new year do not move them.

## Your patterns

After three full cycles the page compares energy before workouts, sleep, mood and workouts a week between phases (up to the last 12 cycles).

- A phase needs five days with a value. A difference is named from half a step out of 5 (mood, energy), half an hour (sleep) or one workout a week. Anything smaller is "About the same in every phase". That is a real result.
- A feeling needs four days in at least two cycles. It is "mostly in" a phase when it is at least twice as frequent there as in the others.

These limits are choices of this app, not from a study.

## Training and food

The app never changes a plan, a weight or a calorie goal because of a phase. Reviews of the studies call the effect trivial or unclear and the studies weak. One answer is different: see the next part. Otherwise only the day itself counts: when pain or "Tired" is logged, the page says that an easy day is fine and offers mobility or a walk. Nothing is forbidden.

The weight page has one quiet line when the last weigh-in is 0.4 to 3 kg above the days before **and** it was in the PMS days or the first three days of a period.

## Pregnancy, or a birth not long ago

The app has one question for this (`fit.expecting`). It is yes when the Cycle page **or** My plan says so. A Cycle page that is switched off does not count. Then:

- No calorie cut is suggested, body weight goals and the weekly rate rest, and there are no hints about eating less. A running diet is not changed by itself: My plan offers the number that keeps the weight.
- Fasting asks for the doctor first. So do all running goals and races.
- Weight hints never add weight, the ready score stays at "as usual" or below, and the app offers no goals and no missions.

Outside this page and My plan the word is never shown. The other pages say "because of an answer you gave".

## When the page mentions a doctor

One note at a time, never a diagnosis, and only from what was logged. It can be closed for 60 days. The note on bleeding in pregnancy comes back the next day.

| Note | Rule |
|---|---|
| Bleeding in pregnancy | Any bleeding logged in the last 14 days |
| Bleeding after menopause | Bleeding after 365 days or more without it, with "around menopause" or from age 45 |
| Strong pain | "Pain keeps me from normal things" in the last 35 days |
| Very heavy | A pad or tampon every 1 to 2 hours in the last 35 days, or three heavy days in each of the last two periods. Mentions iron |
| Long bleeding | Once over 8 days, or twice over 7 days |
| No period | 90 days since the last start, without hormonal birth control, pregnancy or menopause |
| Between periods | One day of flow or two of spotting, more than 2 days away from a period |
| Short or long cycles | At least two, and at least half, of the last six under 21 or over 35 days. Over 45 days under age 20 |

## Private

- The log is saved with the other data on the phone and is part of backups. The setup page says so. Syncing between own devices and an own server moves the same data.
- It is not in reports, share pictures, the CSV file, the text for AI helpers, Health Connect, the watch or home screen widgets.
- "Details on Home" off: Home shows only the word Cycle, and the weight page stays silent.
- The reminder is off by default. It comes at 9:00 the day before the expected range and says only "StrideLift: a note for you".
- "Delete all cycle data" removes everything here and nothing else. Older backups still contain it. Resetting the app removes it too.

## Limits

- Dates cannot show whether or when ovulation happened. Only a test or a doctor can.
- Illness, stress, travel, weight loss, new medicine and the first years of periods all move a cycle.
- The app does not know about conditions such as PCOS, endometriosis or thyroid problems.
- Teenagers may use it. The text has no sexual content.

## Sources

Opened and read on 24 December 2026, all nhs.uk:

- [Periods and fertility in the menstrual cycle](https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/): 21 to 35 days, periods of 2 to 7 days, ovulation 10 to 16 days before the next period, hormonal methods that stop ovulation.
- [Irregular periods](https://www.nhs.uk/symptoms/irregular-periods/), [Missed or late periods](https://www.nhs.uk/symptoms/missed-or-late-periods/): under 21 or over 35 days, longer than 7 days, three missed periods, and stress, weight loss and too much exercise as causes.
- [Heavy periods](https://www.nhs.uk/conditions/heavy-periods/), [Iron deficiency anaemia](https://www.nhs.uk/conditions/iron-deficiency-anaemia/): a pad or tampon every 1 to 2 hours; heavy periods as a very common cause of low iron.
- [Bleeding between periods](https://www.nhs.uk/symptoms/vaginal-bleeding-between-periods-or-after-sex/), [Postmenopausal bleeding](https://www.nhs.uk/symptoms/post-menopausal-bleeding/), [Bleeding in pregnancy](https://www.nhs.uk/pregnancy/common-symptoms/vaginal-bleeding/), [Early days after a birth](https://www.nhs.uk/pregnancy/labour-and-birth/early-days/).
- [Period pain](https://www.nhs.uk/symptoms/period-pain/): when to ask for help, and gentle exercise. [PMS](https://www.nhs.uk/conditions/pre-menstrual-syndrome/), [Period problems](https://www.nhs.uk/conditions/periods/period-problems/): the signs, up to 2 weeks before a period.
- [Menopause and perimenopause](https://www.nhs.uk/conditions/menopause-and-perimenopause/what-are-menopause-and-perimenopause/), [Combined pill](https://www.nhs.uk/contraception/methods-of-contraception/combined-pill/what-is-it/), [Natural family planning](https://www.nhs.uk/contraception/methods-of-contraception/natural-family-planning/).

Only a summary or search extract could be read:

- [ACOG Committee Opinion 651](https://www.acog.org/clinical/clinical-guidance/committee-opinion/articles/2015/12/menstruation-in-girls-and-adolescents-using-the-menstrual-cycle-as-a-vital-sign), 2015, reaffirmed 2025. The abstract was opened. The 21 to 45 days for teenagers come from a search extract of the full text.
- McNulty and others, 2020, Sports Medicine: a trivial effect of the phase on performance, quality of the studies mostly low, no general advice for training by phase.
- Colenso-Semple and others, 2023, Frontiers in Sports and Active Living: too early to say that phases change strength or muscle growth.
- Bull and others, 2019, npj Digital Medicine: in 612,613 cycles the luteal phase was about 12 days, and the follicular phase about 17.
- Kanellakis and others, 2023, American Journal of Human Biology: about 0.5 kg more on period days in 42 women, mostly water.

Checking against the real pages changed four notes: pregnancy (who to call, and when it is an emergency), strong pain, bleeding between periods and a missing period.
