# Three small missions a week, and levels for showing up

Both sit inside what was there already: medals, challenges and weeks in a row. Nothing here is a duty, and nothing is lost when it does not happen.

| | What it is for | Where |
|---|---|---|
| **Medals** | One single achievement, once | Profile, Medals |
| **Weeks in a row** | Your rhythm: did you move this week? | Flame on Home |
| **Challenges** | The month as a whole, and goals you set yourself | Home, More, Challenges |
| **Missions** | Three small things for this week, picked for you | Home, and first on the challenges page |
| **Levels** | How often you came back and looked after yourself | The top of the challenges page, and one card on Profile |

The code: choosing in `lib/models/missions.dart`, points in `lib/models/levels.dart`, reading your logs in `lib/state/play_state.dart`, the card in `lib/widgets/mission_card.dart`, tests in `test/missions_test.dart`.

## Missions

> **Three for this week**
> Take a 10 minute walk on a day without training
> Do 2 sets for the upper chest, 0 of 2
> Sleep 7 hours or more on 5 nights, 1 of 5

New ones come on the first day of your own week. They tick by themselves from your normal logs, and a tick stays even if you delete the entry. A missed one just goes away: no red, no message, no loss.

### How three are picked

1. The app looks at your last 28 days (for parts of a muscle 14 days) and at what is still possible this week.
2. It makes a list of everything that fits. Each entry gets a number for how much it is missing.
3. What you had last week gets a lower number, even lower if it was missed. A part of a muscle that was asked for rests for four weeks.
4. It takes the best three together: **one easy, one normal, one that asks a little more**, from different areas (training, easy movement, sleep and mood, food).
5. The same three never come twice within 26 weeks.

The same data, day and week always give the same three. There is no dice. The three are saved when you first open the app in a week, so they do not change under you.

### What can come

| Mission | Offered when | Counts |
|---|---|---|
| 2 or 4 sets for a part of a muscle | Less than 2 sets for it in 14 days, on a day of your plan that has this muscle, with your equipment and level | Sets, like in [Muscle parts](MUSCLE_PARTS.md) |
| Run once more than last week | Repeating last week plus one run stays under the running limit, one day stays free, no running plan | Days with a run |
| Run as often as last week, or the runs of your plan | You ran twice or more, or you follow a plan | Days with a run |
| 1 rep more than last time | Any exercise was done twice in 28 days | One set better than last time |
| 1 or 2 new exercises | From the third workout on | An exercise never done before |
| 1 workout, any size | Nothing for 14 days or more | Any workout |
| Walk for 10 minutes | A day without training is left | A logged walk of 10 minutes on such a day |
| Stretch, 5 minutes is enough | Always, unless ill, in pain or pregnant | The stretching in the app, yoga, pilates, or a logged stretch |
| Days free of training | Six days a week or more, tired, or ill | Days that are over, without training |
| Nights of 7 hours | At least 2 such nights in the last 28 days. Otherwise it would not be reachable | Nights |
| Write down sleep, say how you feel | | Days |
| Say how your muscles feel | You train and the question is on | One answer |
| One line in the journal | | One note |
| Protein goal | Goals are set and shown, meals logged, and you reached it once or came to half of it | Days with 90 % of the goal |
| Breakfast, or three meals on one day | You log food and do not fast | Days |
| Water goal | You log water | Days |

"One more" is always small: your usual number plus 1, or plus 2 for the third mission, never more than 6 days.

**The running limit** is the one the app uses elsewhere: 10 percent or 2 km more than your average week of the last 4 weeks, whichever is more. The mission says the number. After a jump in distance it is not offered.

### What never comes

- Losing weight, weighing, eating less, fasting, calories.
- Anything from the lifestyle page or the period log. Neither is ever named.
- Protein, water or meals if you hid them, protein or water with a kidney condition, water with a heart condition, any food after an eating disorder answer.
- A second list for the same thing: if your own challenge counts moods, no mission does. If the month asks for new exercises or records, no mission does.

### When you are not well

| Situation | What changes |
|---|---|
| Sick or injury day in the last 3 days, "sick" in the mood, a note about pain in the last 7 days, pregnancy | No mission with movement. Rest, sleep, mood, journal, food. Two easy ones and one normal. Open ones change at once, and the card says "Changed to easy ones. Rest comes first." |
| Tired by the rules of the day card or the form chart | At most one short stretch. A walk mission stays open. An open training mission waits: "Not today. Rest comes first.", or "Take it easier first." when the day card does not say rest |
| Heart condition or an eating disorder answer | No extra run, no record, no walk mission, nothing that asks a little more with movement |
| Within 3 weeks after a break of 14 days, or 3 sick days in 28 | Nothing that asks a little more with movement. During the break itself no parts, records or new exercises |

If someone chose "pregnant" on the private period page, this is respected without saying so.

### Swap and hide

- **Swap for another**, once for each mission. The new one is about as hard and of a kind you did not see this week.
- **X on the card** hides it for this week. After three weeks in a row it stays away from Home until you tap "Show on Home" on the challenges page.
- On a small screen with large text the card shows one mission and "2 more".

### Missions and the monthly challenge

People should not see two lists for the same thing. So:

- **Home shows one card.** While a mission is open, it is the missions card, in the one place for an [extra card](READY.md#one-extra-card-on-home). The recovery question, the evening minute and a new photo reminder go first there. The monthly challenge card comes back when all three are done (from the next day) or when the missions are hidden.
- **Different jobs.** The month adds everything up (workouts, minutes, distance). The week names three concrete things. Same things are left out, see above.
- **On the challenges page** the week stands above the month, with one sentence that everything counts for both.

The monthly challenge stays because the gold month and older months hang on it.

## Levels

| What | Points | Limit |
|---|---|---|
| A workout, run or sport, any size | 10 | Once a day |
| A rest day from your plan (or marked as Rest), within 3 days after training | 5 | Twice a week |
| A mission done | 10 | Three a week |
| A week with your own goal reached | 20 | Once a week |

- **No points** for weight on the bar, long sessions, records, distance, eating less, weighing, streaks or opening the app. A second workout on the same day gives nothing.
- **Nothing is ever taken away.** Not after a break, not when you delete a workout. Deleting and entering it again gives nothing extra.
- Sick days cost nothing.

30 levels with names from "First step" to "Here to stay". Points for level n: `4 × (n − 1) + 16 × (n − 1)²`.

| Level | Points | With 3 workouts, 2 rest days, the goal and 1 to 2 missions a week (about 75) |
|---|---|---|
| 2 | 20 | second day |
| 3 | 72 | 1 week |
| 5 | 272 | 4 weeks |
| 10 | 1,332 | 4 months |
| 15 | 3,192 | 10 months |
| 20 | 5,852 | 1 year and a half |
| 30 | 13,572 | 3 years and a half |

**People who used the app before** start with points for their history: 10 for each active day, 10 for the rest in each week with two active days or more, 20 for each week that reaches today's goal. Missions did not exist then. No celebration for that, and none after an import that jumps three levels or more.

**Shown small:** one line on Profile, and one short message for each new level, after any medal. No confetti, no notification.

**Old line on Profile.** Before, "Level 7" meant 70 workouts, one level for every 10. That number is gone. For people with many workouts the new number can be smaller, because later levels take longer.

**Off:** Settings, Home, "Points and levels" hides them. Points are still counted quietly, so switching on again is fair. "Medals and challenges" above it switches off all of it, missions too.

## Your data

Missions and points are saved with your other data and are in backups. The last 26 weeks of missions are kept. Old backups load without them and count the history again. Older app versions ignore them. Reset deletes them. Deleting all workouts deletes the points too, like the medals. They are not in shared pictures, reports, the watch or notifications.

## Twelve weeks for six made-up people

Made with the real app code. E is easy, N normal, S a little more. **done** means that the person did it. They did about two out of three. Points include the four weeks before.

### Beginner at home

Three workouts a week with push-ups and squats, place with no equipment, notes the mood in the first weeks.

| Week | First | Second | Third | Points, level |
|---|---|---|---|---|
| 1 | E: Take a 10 minute walk on a day without training **done** | N: Stretch on 2 days, 5 minutes is enough **done** | N: Say how you feel on 4 days | 110, 3 |
| 2 | E: Write down your sleep on 2 days **done** | N: Do 2 sets for the back of the thigh | S: Do 1 rep more than last time in any exercise | 180, 4 |
| 3 | E: Say how your muscles feel the day after training | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 4 sets for the calf **done** | 230, 4 |
| 4 | E: Write 1 line in your journal **done** | N: Take a 10 minute walk on 2 days without training **done** | S: Do 1 rep more than last time in any exercise | 330, 5 |
| 5 | E: Write down your sleep on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough | S: Do 4 sets for the upper chest **done** | 410, 5 |
| 6 | E: Say how you feel on 2 days | N: Take a 10 minute walk on 2 days without training **done** | S: Sleep 7 hours or more on 3 nights | 500, 6 |
| 7 | E: Write 1 line in your journal **done** | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 4 sets for the back of the thigh | 580, 6 |
| 8 | E: Write down your sleep on 2 days **done** | N: Take a 10 minute walk on 2 days without training | S: Do 1 rep more than last time in any exercise | 650, 7 |
| 9 | E: Stretch once, 5 minutes is enough | N: Sleep 7 hours or more on 2 nights | S: Do 4 sets for the calf **done** | 720, 7 |
| 10 | E: Say how your muscles feel the day after training **done** | N: Take a 10 minute walk on 2 days without training **done** | S: Do 1 rep more than last time in any exercise | 820, 8 |
| 11 | E: Say how you feel on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough | S: Do 4 sets for the upper chest **done** | 900, 8 |
| 12 | E: Write down your sleep on 2 days | N: Take a 10 minute walk on 2 days without training **done** | S: Do 4 sets for the back of the thigh **done** | 1000, 8 |

### Steady lifter

Upper and lower body, four days a week, no exercise for the back of the thigh, calf or upper chest, sleeps 6 to 7.5 hours.

| Week | First | Second | Third | Points, level |
|---|---|---|---|---|
| 1 | E: Stretch once, 5 minutes is enough **done** | N: Sleep 7 hours or more on 3 nights | S: Do 4 sets for the back of the thigh | 340, 5 |
| 2 | E: Take a 10 minute walk on a day without training **done** | N: Say how you feel on 4 days | S: Do 1 rep more than last time in any exercise | 435, 6 |
| 3 | E: Say how your muscles feel the day after training | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 4 sets for the calf **done** | 525, 6 |
| 4 | E: Write 1 line in your journal **done** | N: Take a 10 minute walk on 2 days without training **done** | S: Do 1 rep more than last time in any exercise | 630, 7 |
| 5 | E: Stretch once, 5 minutes is enough **done** | N: Sleep 7 hours or more on 3 nights **done** | S: Do 4 sets for the upper chest **done** | 730, 7 |
| 6 | E: Say how you feel on 2 days | N: Take a 10 minute walk on 2 days without training **done** | S: Do 4 sets for the back of the thigh **done** | 835, 8 |
| 7 | E: Stretch once, 5 minutes is enough **done** | N: Sleep 7 hours or more on 3 nights | S: Do 1 rep more than last time in any exercise **done** | 925, 8 |
| 8 | E: Write 1 line in your journal **done** | N: Take a 10 minute walk on 2 days without training | S: Do 4 sets for the calf **done** | 1015, 8 |
| 9 | E: Say how your muscles feel the day after training | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 1 rep more than last time in any exercise **done** | 1105, 9 |
| 10 | E: Say how you feel on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 4 sets for the upper chest | 1195, 9 |
| 11 | E: Take a 10 minute walk on a day without training **done** | N: Sleep 7 hours or more on 3 nights **done** | S: Do 1 rep more than last time in any exercise **done** | 1310, 9 |
| 12 | E: Write 1 line in your journal | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 4 sets for the back of the thigh **done** | 1400, 10 |

### Runner

Three runs a week, 19 km, sleeps 7 hours or more on six nights.

| Week | First | Second | Third | Points, level |
|---|---|---|---|---|
| 1 | E: Stretch once, 5 minutes is enough **done** | N: Say how you feel on 4 days **done** | S: Run 4 times, 1 more than last week | 300, 5 |
| 2 | E: Take a 10 minute walk on a day without training **done** | E: Sleep 7 hours or more on 5 nights **done** | S: Run 4 times, 1 more than last week **done** | 420, 6 |
| 3 | E: Write 1 line in your journal | N: Stretch on 2 days, 5 minutes is enough **done** | S: Say how you feel on 5 days **done** | 500, 6 |
| 4 | E: Sleep 7 hours or more on 5 nights **done** | N: Take a 10 minute walk on 2 days without training **done** | S: Run 4 times, 1 more than last week | 610, 7 |
| 5 | E: Say how you feel on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough | S: Run 4 times, 1 more than last week **done** | 700, 7 |
| 6 | E: Sleep 7 hours or more on 5 nights **done** | N: Take a 10 minute walk on 2 days without training **done** | S: Say how you feel on 5 days **done** | 815, 8 |
| 7 | E: Write 1 line in your journal **done** | N: Stretch on 2 days, 5 minutes is enough **done** | S: Run 4 times, 1 more than last week | 895, 8 |
| 8 | E: Sleep 7 hours or more on 5 nights **done** | N: Say how you feel on 4 days | S: Take a 10 minute walk on 3 days without training **done** | 1015, 8 |
| 9 | E: Stretch once, 5 minutes is enough | E: Keep 2 days free of training **done** | E: Write 1 line in your journal **done** | 1095, 9 |
| 10 | E: Say how you feel on 2 days **done** | N: Take a 10 minute walk on 2 days without training **done** | S: Run 4 times, 1 more than last week | 1205, 9 |
| 11 | E: Sleep 7 hours or more on 5 nights **done** | N: Stretch on 2 days, 5 minutes is enough | S: Run 4 times, 1 more than last week **done** | 1295, 9 |
| 12 | E: Write 1 line in your journal | N: Say how you feel on 4 days **done** | S: Take a 10 minute walk on 3 days without training **done** | 1410, 10 |

### Hybrid

Two lifting days and two runs a week, logs three meals on five days.

| Week | First | Second | Third | Points, level |
|---|---|---|---|---|
| 1 | E: Stretch once, 5 minutes is enough **done** | N: Do 2 sets for the back of the thigh **done** | S: Reach your protein goal on 5 days | 270, 4 |
| 2 | E: Take a 10 minute walk on a day without training **done** | N: Say how you feel on 4 days | S: Do 1 rep more than last time in any exercise | 360, 5 |
| 3 | E: Write down your sleep on 2 days | N: Stretch on 2 days, 5 minutes is enough **done** | S: Run 3 times, 1 more than last week | 420, 6 |
| 4 | E: Say how your muscles feel the day after training **done** | N: Do 2 sets for the calf **done** | S: Reach your protein goal on 5 days | 490, 6 |
| 5 | E: Write 1 line in your journal **done** | N: Stretch on 2 days, 5 minutes is enough | S: Do 1 rep more than last time in any exercise | 550, 6 |
| 6 | E: Take a 10 minute walk on a day without training | N: Say how you feel on 4 days **done** | S: Do 4 sets for the back of the thigh **done** | 620, 7 |
| 7 | E: Log your breakfast on 4 days **done** | N: Write down your sleep on 4 days **done** | S: Run 3 times, 1 more than last week | 690, 7 |
| 8 | E: Stretch once, 5 minutes is enough **done** | N: Sleep 7 hours or more on 2 nights | S: Reach your protein goal on 5 days **done** | 760, 7 |
| 9 | E: Say how your muscles feel the day after training | N: Do 2 sets for the calf **done** | S: Do 1 rep more than last time in any exercise | 820, 8 |
| 10 | E: Say how you feel on 2 days **done** | N: Do 2 sets for the front of the shoulder **done** | S: Reach your protein goal on 5 days | 890, 8 |
| 11 | E: Write 1 line in your journal **done** | N: Stretch on 2 days, 5 minutes is enough | S: Run 3 times, 1 more than last week | 950, 8 |
| 12 | E: Take a 10 minute walk on a day without training | N: Write down your sleep on 4 days **done** | S: Do 4 sets for the upper chest **done** | 1020, 8 |

### Back after illness

Trained three days a week, then sick for three weeks, then slowly back to two days.

| Week | First | Second | Third | Points, level |
|---|---|---|---|---|
| 1 | E: Keep 2 days free of training **done** | E: Write down your sleep on 2 days **done** | N: Say how you feel on 4 days **done** | 250, 4 |
| 2 | E: Keep 2 days free of training **done** | E: Write 1 line in your journal | N: Say how you feel on 4 days **done** | 270, 4 |
| 3 | E: Keep 2 days free of training **done** | E: Write down your sleep on 2 days **done** | N: Say how you feel on 5 days **done** | 300, 5 |
| 4 | E: Do 1 workout, any size **done** | N: Stretch on 2 days, 5 minutes is enough **done** | S: Sleep 7 hours or more on 3 nights | 330, 5 |
| 5 | E: Take a 10 minute walk on a day without training **done** | N: Do 2 sets for the upper chest | S: Write down your sleep on 5 days **done** | 420, 6 |
| 6 | E: Say how your muscles feel the day after training | N: Stretch on 2 days, 5 minutes is enough **done** | S: Say how you feel on 6 days **done** | 470, 6 |
| 7 | E: Take a 10 minute walk on a day without training **done** | N: Do 2 sets for the lower back **done** | S: Sleep 7 hours or more on 3 nights | 560, 6 |
| 8 | E: Write down your sleep on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough | S: Do 1 rep more than last time in any exercise | 600, 7 |
| 9 | E: Write 1 line in your journal | N: Take a 10 minute walk on 2 days without training **done** | S: Do 4 sets for the back of the shoulder **done** | 700, 7 |
| 10 | E: Say how you feel on 4 days **done** | N: Stretch on 2 days, 5 minutes is enough **done** | S: Do 1 rep more than last time in any exercise | 770, 7 |
| 11 | E: Write down your sleep on 2 days **done** | N: Take a 10 minute walk on 2 days without training | S: Do 4 sets for the upper chest **done** | 820, 8 |
| 12 | E: Stretch once, 5 minutes is enough | N: Sleep 7 hours or more on 2 nights | S: Do 4 sets for the lower back **done** | 860, 8 |

### Only food

Logs lunch and dinner, sometimes breakfast and water, no workouts.

| Week | First | Second | Third | Points, level |
|---|---|---|---|---|
| 1 | E: Stretch once, 5 minutes is enough **done** | N: Say how you feel on 4 days **done** | S: Reach your protein goal on 3 days | 20, 2 |
| 2 | E: Take a 10 minute walk **done** | N: Write down your sleep on 4 days | S: Log breakfast, lunch and dinner on 5 days **done** | 90, 3 |
| 3 | E: Write 1 line in your journal | N: Stretch on 2 days, 5 minutes is enough **done** | S: Reach your water goal on 3 days **done** | 110, 3 |
| 4 | E: Say how you feel on 2 days **done** | N: Take a 10 minute walk on 2 days **done** | S: Log your breakfast on 5 days | 190, 4 |
| 5 | E: Write down your sleep on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough | S: Log breakfast, lunch and dinner on 5 days **done** | 210, 4 |
| 6 | E: Say how you feel on 2 days | N: Take a 10 minute walk on 2 days **done** | S: Reach your protein goal on 5 days **done** | 290, 5 |
| 7 | E: Write 1 line in your journal **done** | N: Take a 10 minute walk on 2 days **done** | S: Reach your water goal on 3 days | 370, 5 |
| 8 | E: Stretch once, 5 minutes is enough **done** | N: Write down your sleep on 4 days | S: Log breakfast, lunch and dinner on 5 days **done** | 390, 5 |
| 9 | E: Write 1 line in your journal | N: Take a 10 minute walk on 2 days **done** | S: Reach your protein goal on 5 days **done** | 470, 6 |
| 10 | E: Say how you feel on 2 days **done** | N: Stretch on 2 days, 5 minutes is enough **done** | S: Log your breakfast on 5 days | 490, 6 |
| 11 | E: Write down your sleep on 2 days **done** | N: Take a 10 minute walk on 2 days | S: Log breakfast, lunch and dinner on 5 days **done** | 510, 6 |
| 12 | E: Say how you feel on 2 days | N: Stretch on 2 days, 5 minutes is enough **done** | S: Reach your protein goal on 5 days **done** | 530, 6 |

What reading all 216 missions showed and what was changed because of it:

- A part of a muscle came back four weeks in a row when it was ignored. Now it rests for four weeks.
- After the illness the first week asked for upper chest sets at once. Now it is one workout of any size.
- "On a day without training" made no sense for someone who never trains. They read "Take a 10 minute walk".
- "Log your breakfast on 5 days" came for someone who already did. Now a normal mission is always above the usual number.
- The food logger was asked for protein on 6 days while logging 5. Food missions now stop at 5.

## People who had a level before 1.10.0

Until 1.9.0 the level was one for every 10 workouts. At the first start of 1.10.0 the app compares the old level with the new one and gives the missing points once, up to level 25. So the number stays the same up to 25. People who were above 25 (more than 250 workouts) start at 25 or a little higher, and one sentence on the level line and in the level window says so until they have opened it once.

## What it cannot know

- Whether a mission fits your week at work, or a holiday. Swap or ignore it.
- Pain or illness that you did not enter.
- For people without a plan or a split, which day is a rest day. They can mark a day as Rest to get those points.
- The numbers (points, 28 days, the steps between levels) are our own choice, not from a study. Nobody has tested whether missions keep people training.
