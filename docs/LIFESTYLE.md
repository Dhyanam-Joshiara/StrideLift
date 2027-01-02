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
- **The dots of the last 14 days have a colour.** Blue is once, or a Yes without an amount. More than that is yellow, and from there it goes over orange to red. The dot also grows a little, so the colour is not the only sign.

| | Yellow up to | Red from |
|---|---|---|
| Alcohol | 3 drinks | 6 drinks |
| Cigarettes | 5 | 15 |
| Weed, masturbation | 2 times | 4 times |

These steps are our own choice, asked for by the owner. They say "more than usual", not "dangerous".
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

For alcohol, cigarettes and weed only: at most a number a week, or a number of days without a week, or no aim. The page shows the week next to the aim. It does not praise, warn or count streaks.

## What it gives back

The page compares the night and the mood after days with a Yes and after days with a No, from the last 180 days.

- It speaks only after **8 days on each side** for which the next night or mood is known.
- Sleep differs when the gap is at least 20 minutes, mood when it is at least 0.4 of a step. The gap must also be at least twice its standard error, a usual measure for how much an average jumps around by chance.
- The comparing is shared with [What works for you](READY.md#what-works-for-you), in `lib/models/two_sides.dart`.
- Four answers are possible: less, more, about the same, or "went up and down too much to say".
- Both averages and the number of days stand below, and "Something else can be the reason."
- Masturbation is compared in the same way since 1.15.2. The app never says by itself that it helps or harms.

## What it does to the ready score and the workout

Since 1.15.2, on by default for people who use this page. "Count in my ready score" on the page switches it off.

The notes of **yesterday and today** count, the stronger of the two for each habit. Two days later they are over.

| Note | Off the [ready score](READY.md) | Tired points |
|---|---|---|
| Alcohol, under 3 drinks or no amount | 5 | 0 |
| Alcohol, 3 to under 6 drinks | 10 | 1 |
| Alcohol, 6 drinks or more | 20 | 2 |
| Cigarettes, under 5, 5 to 14, 15 or more | 3, 5, 10 | 0 |
| Weed today | 10 | 1 |
| Weed yesterday | 5 | 0 |
| Masturbation yesterday | 0, or 5 if your own notes show less sleep or a lower mood after such days | 0 |

Together at most 25 off and 2 points. The points are the ones of the [weight hints](WEIGHT_HINTS.md): with 1 point no hint asks for more, with 2 points the workout gets lighter.

- On Home and in the workout the app only says "Lifestyle notes", never which one or how much.
- Cigarettes never hold the weights back. Somebody who smokes every day would otherwise never be offered more weight.
- **Why masturbation does not count by itself:** nine studies with 133 people found no difference in strength or fitness after sex or masturbation in the day before. If it costs *you* sleep or mood, your own notes show it, and then it counts.
- The numbers are our own round choices. The studies below say that there is an effect and that it grows with the amount, not how many points it is worth.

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

One closed line under the days. Opened, it shows one fact for each thing you note, with its source.

## Privacy

- Saved with the other data on the phone and in backups. The page says so before anything is switched on.
- Never in reports, share pictures, posts, CSV, AI texts, Health Connect, the watch, widgets, notifications or debug prints. A test fails if any other file uses these notes. The ready score and the weight hints get only two numbers from here: how much off, and how many tired points.
- "Delete all lifestyle notes" removes everything here and switches it off. "Alcohol" in sleep notes stays, because it belongs to sleep. Backups made before still contain the old notes.
- If you sync several devices, the days of both are joined.

## Sources

For the score, read on 1 January 2027 as summaries, not in full:

| What | Found | Page |
|---|---|---|
| Alcohol in the evening | In 4,098 people the recovery in the night dropped by 9, 24 and 39 points after a little, more and much alcohol, also in people who train | [Pietilä and others, 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC5878366) |
| Much alcohol after training | 8 men built 24% less muscle protein, even with protein | [Parr and others, 2014](https://pmc.ncbi.nlm.nih.gov/articles/PMC3922864) |
| Cigarettes | Smoking can make heart, lungs and muscles respond worse to exercise, also in young and active people | [Review, 2015](https://www.frontiersin.org/articles/10.3389/fphys.2015.00376/full) |
| Weed | Training right after it gets worse, not better. About the next day little is known | [Charron and others, 2021](https://pubmed.ncbi.nlm.nih.gov/32734752/) |
| Sex and masturbation | No difference in strength or fitness, 30 minutes to 24 hours later | [Zavorsky and Brooks, 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC9481637) |

For the rest, opened on 24 December 2026:

| In the app | What the page says | Page |
|---|---|---|
| Do not stop suddenly | "It can be very dangerous to stop drinking suddenly if you're dependent on alcohol. If you get withdrawal symptoms, get medical help before you try to stop drinking." | nhs.uk/conditions/alcohol-use-disorder |
| Alcohol and sleep | Lists "alcohol, caffeine or nicotine" among the most common causes of insomnia | nhs.uk/conditions/insomnia |
| Help with stopping to smoke | "Counselling and medication can more than double a tobacco user's chance of successful quitting." | who.int, fact sheet Tobacco |
| Weed and driving | "Cannabis slows thinking and reactions, and affects coordination, including the skills needed for safe driving." | who.int, Cannabis (drugs, psychoactive) |
| Quitline | "To quit tobacco, call 1800 112 356 (toll free)" | ntcp.mohfw.gov.in/national_tobacco_quit_line_services |
| De-addiction | "A Toll-free Helpline Number 14446 for de-addiction" | pib.gov.in, releases 2010097, 2085142 and 2244520 |
