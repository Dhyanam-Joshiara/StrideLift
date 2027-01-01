# Ready score, What works for you, Evening minute

Three features made only from what you already log. The app shows and suggests. Nothing changes without your tap. None of this is a medical value.

Periods are not used in any of the three, and never named. Lifestyle notes lower the ready score, for people who use that page, and are only called "Lifestyle notes" ([how much](LIFESTYLE.md#what-it-does-to-the-ready-score-and-the-workout)). One answer counts: "Pregnancy" on the Cycle page or in My plan. Then the score never asks for more than last time and says "because of an answer you gave", without the word.

# Ready score

> **83** · Good day for the planned workout: Legs
> Slept well, 7h 42m · Good mood · Muscles are rested · **Start**

Shown at the top of Home until you have trained that day. When the advice is not "train as planned", the button of the race card below says the advised action, and **Start as planned** is in its **More** menu. A tap opens how the number is made. The rules are in `lib/models/ready_score.dart`, what goes in is collected in `lib/state/ready_state.dart`, what you see is in `lib/widgets/ready_card.dart` (`ReadyCard` with buttons, `ReadyLine` for the coloured top of Home).

## The number

| Part | Counts | How it is made |
|---|---|---|
| Sleep last night | 35% | 100 at your usual hours or more, 25 less for each hour below. Under 5 hours at most 40. If you rated the night, hours count 60% and the rating 40% (Awful 10, Bad 35, Okay 70, Good 90, Great 100) |
| Mood today | 20% | Awful 15, Low 40, Okay 75, Good 90, Great 100. "Tired", "Sore", "Pain" or "Slept badly" takes 15 off |
| Muscles | 25% | How far the muscles for today have recovered. Your answers come first, the estimate second ([how](RECOVERY.md)). A run in the last days counts for the legs |
| Training of the last days | 20% | Starts at 100. 4 hard days in a row take 15 off, 5 take 30, 6 or more take 60. Much more training than usual takes 35 off, more running than usual 20, one big jump in a run 15 |

The number is the average of the parts that are known. Notes on the [Lifestyle](LIFESTYLE.md) page can take up to 25 off.

**Naps count.** The hours are your main sleep plus naps of that day. A nap without a night leaves sleep unknown. The rating is the one of the main sleep ([rule](MOOD_AND_SLEEP.md#naps-and-a-second-sleep)).

**Your usual sleep** is the middle of your nights 3 to 30 days ago, as in the [weight hints](WEIGHT_HINTS.md). Until 5 nights are known it is 7 hours, and the app does not call that your usual. A person who always sleeps 5h 40m is not marked down for it.

**A hard day** has lifting, a run, or a sport as hard as badminton or harder. Walks and yoga do not count.

**Missing is unknown, not bad.**
- A missing part is left out. It never counts as zero. The number then says "about".
- At least 60% must be known, so at least three of the four parts. Workouts alone are 45%: the card shows a tip without a number and says what to log, sleep or mood. Sleep and mood alone are 55%: the number comes with the first workout.

## The advice comes first

| Advice | When | Number stays in |
|---|---|---|
| Rest: "A walk is enough today" | Sick today, 3 tired points or more, or 6 hard days in a row | 5 to 34 |
| Lighter: "One set less for each exercise" | 2 tired points | 35 to 54 |
| As usual: "with the weights of last time" | 1 tired point, one sore muscle, an injury, a note about pain, sick in the last days, 14 days without lifting, or a pregnancy answer | 55 to 74 |
| Good day | Nothing of that | 75 to 100 |
| Fasting day: "Go lighter today, eat first if you train hard" | You said yes to a [fasting day](FASTING_DAYS.md) and the advice would be "Good day" | Stays as it is |

The tired points are the ones of the weight hints, from the same code. If the sum would fall outside the range, the number is moved to its edge, and the page behind the card says so.

**It cannot disagree with the weight hints.** On a good day no hint holds you back for being tired. On other days no hint asks for more. A test compares both for 20,000 random days. To make this true the hints learned two new facts: 6 hard days in a row (2 points) and much more training than usual (1 point).

**Starting anyway.** When the day says walk or rest and you start the planned workout, the workout page says "A walk would be enough today" until the first set is ticked. A walk mission does not wait on such a day.

## The tap

| Tip | Button |
|---|---|
| Good day, as usual, light week | Starts the planned workout, sport or run. Without a plan it starts the suggested one |
| Lighter, fasting day | Starts the same workout with one set less for each exercise that has 3 or more, one weight step down (or 2 reps less when the step is bigger than 15%). It counts as an easy workout, so your next targets do not drop. **Train as usual** brings everything back until the first set is done |
| Sore muscles for today | Opens the page to pick other muscles |
| Hurt | Opens the start page, so you choose what does not hurt |
| Rest or a free day | Starts a walk |
| Sick | Moves today's plan to the next free day, with Undo |

# What works for you

> **After 7h 30m of sleep or more you lift 5% more**
> 23 days compared with 15 days

A card on Progress. At most three sentences, clear ones first, the newest on top. The rules are in `lib/models/patterns.dart`, the comparing itself is shared with [Lifestyle](LIFESTYLE.md) in `lib/models/two_sides.dart`.

## The seven questions

| Question | Two sides | Compared | Smallest difference |
|---|---|---|---|
| Sleep and lifting | Nights at or above your middle, and below | Best set of each exercise | 2% |
| Sleep and running pace | The same | Pace, turned into a 5 km pace | 2% |
| Training and mood | Mood noted after a workout, and days without one | Mood | 0.4 of a step |
| Time of day | Started before 2 pm, or later | Best sets | 2% |
| Rest days | Lifted the day before, or not | Best sets | 2% |
| Protein | Goal reached the day before, or not | Best sets | 2% |
| Water | Goal reached that day, or not | Mood | 0.4 of a step |

- Only the last 180 days. A day without an entry is left out, never counted as "no".
- **Getting stronger is not a pattern.** Each set or run is compared with your own trend in the 35 days around it. A day more than 15% off is ignored.
- Light workouts and interval runs are left out.
- Protein is only looked at for adults with a calorie goal, and not with habits only, a kidney or an eating disorder answer in My plan. Water is not looked at with a heart or kidney answer.

## Not fooled by chance

Who asks many questions finds something by luck. So:

1. The questions and limits are fixed. The app never searches for the split that looks best.
2. 8 days on each side.
3. The gap must be at least **3 times** its standard error. Lifestyle asks one question at a time and uses 2.
4. The older half and the newer half of the days must point the same way.
5. "About the same" and "too much up and down to say" are answers too. Of the second kind at most one is shown.

Tried with 1,500 made-up people who have no pattern at all: 3 to 4% were told one, against about 25% with the looser rule. A real difference of 5% was found for more than 8 of 10 people after 60 days. Looking again every week raises the 3 to 4% a little.

It never says why. Somebody may sleep longer on Sundays and also lift with a friend then. The page behind each sentence says that something else can be the reason. If you follow the ready score, you go lighter after bad nights, and that alone can make short nights look weaker.

While sleep and lifting is answered here, the older card "Sleep and energy" is hidden, so Progress never says two things about it.

# Evening minute

One calm page to close the day. Five taps at most, all optional. The good thing stands on top, Good night at the bottom.

1. **One good thing from today**, written from your data. The first of these that is true: a record, back after 10 days or more, week goal done, a run, sets done, minutes moved, steps, protein, water, slept well, two or more meals logged, a free day. Otherwise "You took a minute for yourself."
2. Mood
3. Water, one glass a tap
4. A meal you usually log (3 of the last 14 days) but not today. Not during a fast, and not after an eating disorder answer in My plan
5. How hard the workout was
6. Tomorrow: keep it, make it a free day, or move it to the next free day. With Undo

It uses the same storage as the rest of the app. Only the switch, the time and "closed on this day" are new. The code is in `lib/state/evening_state.dart` and `lib/screens/evening_screen.dart`.

- A quiet row on Home from 7 pm, by your own day start. It goes away after the first tap on the page, or with the X, until the next evening.
- No streak, no count, nothing is said about skipped evenings.
- Reminder: **off** by default, 20:30 when switched on, no sound, not on a day that is closed. Text: "StrideLift: a minute for today?"
- Days of a rotation or a running plan cannot be moved from here, only made free.
- With nothing planned for tomorrow it offers "Rest tomorrow" and "Plan a workout".
- After "Good night" the rows under "Next today" on Home stay as they were. The mood is not asked a second time that evening.

# One extra card on Home

Never more than one, under the race card. `homeExtra` in `lib/state/home_extra_state.dart` picks it, `lib/widgets/home_slot.dart` draws it:

1. Race today (the race card itself says it, so nothing is added)
2. The app asks about reminders. In the evening the evening minute goes first, and the question waits
3. How do your muscles feel
4. Evening minute
5. A new version of the app
6. Backup needs your OK, or has not worked for a while
7. The offer to log periods, asked once
8. Progress photo, in the first 3 days it is due
9. [Missions](MISSIONS.md)
10. Progress photo, later
11. Race countdown
12. The monthly or your own challenge

Each one can be answered or closed, then the next one may come. A run that is being recorded is not an extra card: it always shows.

The monthly challenge waits while missions are open. A new level is a short message, not a card.

# Our own choices

All weights, points, ranges and limits here are round numbers of our own, not from a study. What is known about sleep and strength, with sources, is in [Weight hints](WEIGHT_HINTS.md#where-the-numbers-come-from).

# Home, what is where

| Part | Rule |
|---|---|
| Greeting | Good morning from 4, Hello from 12, Good evening from 18 o'clock. With your first name if you gave one |
| Race card | The number is your next workout: everything in your history counts (lifts, runs, sports, typed in and imported ones), plus one. After today's workout it is the number you just reached. On a free or sick day there is no number |
| This week | Blue line: lifting. Yellow line: runs and other sports. "1 of 3" counts the plan, or what you did plus what is still to come if that is more. A tap on the card opens the month, a tap on a day opens the day, holding a day marks it as off |
| Next today | At most two open things, picked by the time of day. Only what you logged in the last 14 days, or everything in your first week. No meals during a fast, on a fasting day, in Ramadan or after an eating disorder answer. No water with a heart or kidney answer |
| "Poha and chai again?" | A meal with exactly the same foods on at least two of the last 7 days. **Add** logs it, with Undo |

The rules are in `lib/models/home_day.dart`, `lib/widgets/home_bib.dart`, `home_week.dart` and `home_next.dart`, the tests in `test/home_look_test.dart`.
