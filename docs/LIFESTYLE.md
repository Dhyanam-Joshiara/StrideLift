# Lifestyle: alcohol, cigarettes, weed, masturbation

A private page to note four things, each only if you switch it on. It is off until then. The rules are in `lib/models/lifestyle.dart`, saving in `lib/state/lifestyle_state.dart`, the page in `lib/screens/lifestyle_screen.dart`, the tests in `test/lifestyle_mood_test.dart`.

## Who sees it

- Only people who gave an age of 18 or more. Under 18 it is nowhere: not on Home, not in help, and "Alcohol" is not offered as a sleep answer.
- If no age is given, the page only says that it needs one.
- If somebody gave only a birth year or an age, the app cannot know the month, so the limit can be off by less than a year.

## Where

Home, More, Lifestyle. After switching something on, one row on Home says "Lifestyle", with a tick when today is answered. It never shows names or amounts. The row can be hidden on the page.

## Logging

- Pick today, yesterday or another day, then tap **No** or **Yes**. That is all that is needed.
- After Yes an amount is possible: drinks, cigarettes or times.
- **Not answered means unknown.** It is never counted as "no", and the page says how many days are open.
- Every answer can be changed or removed.

### Size of a drink

1 drink here is about 10 g of pure alcohol. This is arithmetic: millilitres x strength x 0.789 g, rounded to halves.

| Button | Assumed strength | Alcohol | Counts as |
|---|---|---|---|
| Small peg, 30 ml | 42.8 % | 10 g | 1 |
| Large peg, 60 ml | 42.8 % | 20 g | 2 |
| Beer, 330 ml | 5 % | 13 g | 1.5 |
| Beer, 650 ml | 5 % | 26 g | 2.5 |
| Wine, 150 ml | 12 % | 14 g | 1.5 |

Strong beer has more. The amount can be changed by hand in half steps.

## Own aim

For alcohol, cigarettes and weed only: at most a number a week, or a number of days without a week, or no aim. The page shows the week next to the aim. It does not praise, warn, colour in red or count streaks.

## What it gives back

The page compares the night and the mood after days with a Yes and after days with a No, from the last 180 days.

- It speaks only after **8 days on each side** for which the next night or mood is known.
- Sleep differs when the gap is at least 20 minutes, mood when it is at least 0.4 of a step. The gap must also be at least twice its standard error, a usual measure for how much an average jumps around by chance.
- The comparing is shared with [What works for you](READY.md#what-works-for-you), in `lib/models/two_sides.dart`.
- Four answers are possible: less, more, about the same, or "went up and down too much to say".
- Both averages and the number of days stand below, and "Something else can be the reason."
- Masturbation is only noted. It is never compared, and the app says nowhere that it helps or harms.

## Sleep note and this page

They do not ask twice. "Alcohol" in the note of a night counts as Yes for the evening before. A Yes here is already ticked when you log the next night. If you answer No here or remove the answer, the word also goes from that night.

## Help

A small line "Talk to someone about this" shows for alcohol after 3 days with 6 or more drinks in 14 days, or alcohol on 6 of the last 7 days, and for cigarettes and weed when an aim is set. It opens one short text about a doctor or a trusted person, and one phone line for people in India. The limits are our own choice, not medical limits.

| For | Line in India | Hours |
|---|---|---|
| Cigarettes | Tobacco quitline 1800 11 2356, free | not on the official page, so not in the app |
| Alcohol, weed | De-addiction helpline 14446, free | not on the official page, so not in the app |

A tap opens the phone app with the number filled in. It never calls by itself.

For alcohol the text also says: "If you drink a lot every day, or shake, sweat or feel sick without alcohol, do not stop suddenly. See a doctor first."

## Good to know

One closed line under the days. Opened, it shows one fact for each thing you note, with its source. There is none for masturbation, because the NHS search showed no page about it.

## Privacy

- Saved with the other data on the phone and in backups. The page says so before anything is switched on.
- Never in reports, share pictures, CSV, AI texts, Health Connect, the watch, widgets, notifications or debug prints. A test fails if any other file uses these notes.
- "Delete all lifestyle notes" removes everything here and switches it off. "Alcohol" in sleep notes stays, because it belongs to sleep. Backups made before still contain the old notes.
- If you sync several devices, the days of both are joined.

## Sources

Opened on 24 December 2026:

| In the app | What the page says | Page |
|---|---|---|
| Do not stop suddenly | "It can be very dangerous to stop drinking suddenly if you're dependent on alcohol. If you get withdrawal symptoms, get medical help before you try to stop drinking." | nhs.uk/conditions/alcohol-use-disorder |
| Alcohol and sleep | Lists "alcohol, caffeine or nicotine" among the most common causes of insomnia | nhs.uk/conditions/insomnia |
| Help with stopping to smoke | "Counselling and medication can more than double a tobacco user's chance of successful quitting." | who.int, fact sheet Tobacco |
| Weed and driving | "Cannabis slows thinking and reactions, and affects coordination, including the skills needed for safe driving." | who.int, Cannabis (drugs, psychoactive) |
| Quitline | "To quit tobacco, call 1800 112 356 (toll free)" | ntcp.mohfw.gov.in/national_tobacco_quit_line_services |
| De-addiction | "A Toll-free Helpline Number 14446 for de-addiction" | pib.gov.in, releases 2010097, 2085142 and 2244520 |
