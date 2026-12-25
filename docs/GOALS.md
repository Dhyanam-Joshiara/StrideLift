# Goal date and Beat your last time

Two features that turn the numbers you already log into something to look forward to. The app only shows and suggests. Nothing changes your workout or plan.

## Goal date

> **60 kg × 5**
> At this pace in 4 to 7 weeks.

You can set a goal for:

| Goal | Example |
|---|---|
| A lift | 60 kg × 5, an estimated max of 80 kg, or 20 push-ups |
| A run | 5 km under 30:00, or run 10 km |
| Body weight | 72 kg |

**Where:** on the page of an exercise, and on Progress, where one card shows the nearest goal and the chart leads to it as a dotted line. The other goals are behind "2 more goals". Lifts can also have a deadline, as before.

**How it starts.** The first number is a little above what you do today: for a lift about 4 percent more weight, or a round number up to 10 percent above it. For a run it is the next full minute, or the next common distance. After enough data Progress offers one goal. "Not now" hides offers for 90 days. The app never sets a goal by itself.

**When you get there** the card says "You did it", on the page after the workout or run and on Progress, with "Next one?" and "Not now". For body weight it offers "Hold it here", never another round.

### The sum

The code is in `lib/models/goal_date.dart`. What goes into it is collected in `lib/state/goal_state.dart`.

1. **One number per training day.** For lifts the best set of the day as an estimated max, `weight × (1 + reps / 30)`, or the effort table when you rate your sets. Sets over 12 reps count only when there is nothing else, because the sum is weak there. Light workouts are left out. For runs it is the time over your goal distance. Runs of half to two and a half times that distance are converted with `time × (distance / distance)^1.06`.
2. **Odd values out.** A day more than 12 percent (runs 15, body weight 4) away from the days around it is ignored, unless those days are all far apart from each other. This removes typing mistakes and easy days.
3. **Breaks.** After more than 21 days without the exercise only the days since then count, and the card says so.
4. **Best of each week**, last 16 weeks. For body weight the middle value of each week, because weight jumps from day to day.
5. **The trend** is the middle of the slopes between all pairs of weeks (Theil-Sen). It never hangs on two points. When the last 8 weeks were slower than the whole time, they count double.
6. **Slower with experience.** Progress is assumed to slow down as `ln(1 + time / weeks trained so far)`, with 10 to 200 weeks. Six weeks of fast beginner progress are not stretched into the future as a straight line. Body weight uses a straight line.
7. **A speed limit.** Never faster than 3 percent a week for lifts, 1.5 percent for run times, 10 percent for run distance.
8. **The range.** The doubt is `rate × (0.18 + 0.6 / weeks)` plus how much the weeks scatter around the trend. Less data or jumpy data gives a wider range.

### What the card can say

| Card | When |
|---|---|
| Not enough yet for a date. 2 more days with this exercise. | Fewer than 4 days, 3 weeks, or 14 days from first to last |
| You are close. | The trend is already at the goal |
| In 4 to 7 weeks | The normal case |
| In 8 weeks or more | The late end of the range would be too far away to be useful |
| This takes longer than half a year | More than 26 weeks. No date |
| At the moment it is not getting closer | Less than 0.1 percent a week, going back, or the last 5 weeks no better than the 3 before (up to 1 percent). With **one** next step |
| Not done for 4 weeks | Nothing for more than 21 days |
| No rush. Your goal waits for you. | A note about pain, a sick or injury day, pregnancy or a heart condition |

The next step for a lift is a second day in the week if you train it less than 6 times in 4 weeks, otherwise one more rep per set before more weight. For runs it is one more easy run a week below 8 runs in 4 weeks, otherwise a few faster minutes.

### Body weight

- Only when weight and food goals are visible.
- Not under 18, not without an age, not in pregnancy, not after an eating disorder answer, not with a habits plan.
- A goal below the lowest weight My plan uses (BMI 18.5) is refused everywhere, also on Food and in the weight window. An old one is raised once, with one sentence. Without a height the app asks for it before a lower goal. All limits: [My plan](CALORIE_PLAN.md#the-same-limits-at-every-door).
- People who may not cut in My plan get no weight loss goal here either.
- The speed limits are the ones in [My plan](CALORIE_PLAN.md): 0.25, 0.5, 0.75 or 1 percent a week for losing, 0.5 percent for gaining. If you change faster than 1.2 times that, there is no date, but the sentence "This is faster than My plan goes."

### How good is it?

Checked with made-up people, 2,000 each, whose true progress is known (2 percent random ups and downs, 1 in 10 days missed, 1 in 20 days bad, goal 5 percent above today). "In the range" means that the goal was really reached between the two weeks shown.

| Person | Gets a range | In the range | Told "not getting closer" |
|---|---|---|---|
| Beginner, 4 weeks | 53 % | 74 % | 4 % |
| Beginner, 6 weeks | 73 % | 75 % | 0 % |
| Beginner, 12 weeks | 74 % | 71 % | 7 % |
| Steady lifter, 12 weeks | 44 % | 71 % | 20 % |
| Once a week for 30 weeks | 17 % | 63 % | 41 % |
| Very slow progress, 20 weeks | 8 % | 72 % | 59 % |
| Stuck for 5 weeks after progress | 28 % | 8 % | 56 % |
| Stuck for 7 weeks after progress | 11 % | 6 % | 80 % |
| Real plateau, 12 weeks | 0 % | | 92 % |

So about 1 range in 4 is wrong, a fresh plateau is noticed after 5 to 7 weeks, and very slow progress can look like none. The rest got "in 8 weeks or more" or "longer than half a year". Real people are messier than these.

## Beat your last time

### In a workout

Beside the muscle under the exercise name stands one quiet line: "2 reps ahead of Monday", "Level with Monday", "Monday had 1 rep more". When it is your turn, last time's same set stands beside the set number. After the workout one card adds it up. The code is in `lib/models/beat_last.dart`.

What makes it fair:

- Only as many sets as you have done, set 1 with set 1. Warm-ups and drop sets are left out.
- Only the first part of a set that went lighter.
- One side at a time: both sides added up. A two-sided day is never compared with a one-sided day.
- Same weight: reps. Holds: seconds.
- Different weight: both are turned into an estimated max. Within 4 percent is level. The line says the weight too, "Level with Monday, 2.5 kg heavier".
- Assisted machines: less help is more.
- Kilograms and pounds: differences under 0.25 kg count as the same weight.

**It agrees with the weight hints.** It is silent whenever the hint says the same, lighter or back after a break, after a note about pain, on sick, injury and tired days, in a light workout, when you log a past workout, and for cardio. The percentage beside it hides on those days too, and whenever it would say the opposite. On a very small screen the line takes the place of the folded hint after the first set, so your sets stay in sight.

### In a run

On the run page "Run along with" shows your last run. Tap to choose your best run of about the same length (15 percent shorter or longer, last year) or nobody. The app remembers the choice. While you run you see "40 m ahead of Monday" and the other run as a small circle beside [the line](RUN_LINE.md). If the workout voice is on, it says it at every kilometre or mile. The code is in `lib/models/run_rival.dart`.

- **Fair time.** Both sides use moving time, so a red light costs nothing. Standing still is taken out of the old route too.
- **Old runs without a route** go along at an even pace.
- **GPS lost:** after 12 seconds without a good position it says "Waiting for GPS" and holds the last standing.
- **Level** is less than 10 m or 1 percent of the distance, because GPS is not more exact than that.
- At the end of the other run it shows the time difference and stays there.
- Everything comes from the phone. No internet is needed.
- **Not shown:** on a first run, without a run of 1 km or more in 90 days, on hikes, in guided intervals and running plan days, on tired, sick or painful days.

Both have a switch in Settings, Training. They are on at first.

## Where the numbers come from

None of the publications could be opened while this was written. The network blocked them. The statements below come from search summaries, so check the original before you rely on a detail.

- **Progress slows down like a logarithm.** Steele and others (2022) followed 14,690 people training once a week and used linear-log curves: about 30 to 50 percent stronger in the first year, nearly flat after 1 to 2 years. [Solent University](https://pure.solent.ac.uk/en/publications/long-term-time-course-of-strength-adaptation-to-minimal-dose-resi/), [preprint](https://sportrxiv.org/index.php/server/preprint/view/69)
- **A second day.** Grgic and others (2018) found more strength with more days a week, but not when the total work was the same. So a second day helps because you do more. [PMC6081873](https://pmc.ncbi.nlm.nih.gov/articles/PMC6081873)
- **Run times over other distances.** Riegel (1981), exponent 1.06, for efforts of about 3.5 to 230 minutes. It is often too hopeful for the marathon. [Wikipedia](https://en.wikipedia.org/wiki/Peter_Riegel)
- **Middle of all slopes.** Up to about 29 percent wrong points do not break it. [Wikipedia](https://en.wikipedia.org/wiki/Theil%E2%80%93Sen_estimator)
- **Epley sum, body weight limits:** see [Weight hints](WEIGHT_HINTS.md) and [My plan](CALORIE_PLAN.md).

**Our own choices**, not from a study: 4 days, 3 weeks, 16 and 8 weeks, 21 days, the speed limits for lifts and runs, the size of the doubt, 26 weeks, 4 percent and 12 seconds.

## What it cannot know

- Why something stands still, or what you will do in the next weeks.
- That easy runs were meant to be easy. If all runs of a week were easy, that week looks slow.
- Whether your technique changed, or the machine was a different one.
- Nothing here was tried on a real phone or a real run.
