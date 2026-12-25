# The kilometre line and the first sentence on Progress

## While you run

The line shows your run like a railway line. Every full kilometre (or mile) is a stop with its time, from top to bottom. The yellow dot is you, at the true place between two stops.

| What you do | The stops |
|---|---|
| Run, walk, hike | Every kilometre |
| Ride | Every 5 kilometres |
| You use miles | Every mile, or every 5 miles for rides |
| Intervals, run and walk | The steps of the plan, with a finish. The yellow card above says what comes next and how long it takes |

**The finish.** It is there when the run has an end:

- A race today: the distance of the race. After the first kilometre the line says about how long it takes, average so far times the distance. When you cross it, it keeps your time and the line goes on.
- An easy or long run from the running plan: the plan counts minutes, so the finish is the time, and the line says about how far that is. It moves only when your pace changes clearly.
- Without a target the line fades out after two more stops.

**Fastest** marks the quickest stop so far, from the second one on. **Faster** or **slower** beside your pace compares the last 30 seconds with your average. It is said from 3 seconds a kilometre (1 km/h on a ride). Slower is never red.

**The other runner** is the small circle on the dotted lane, at the same scale. If the gap is longer than the stretch between two stops, the circle waits at the edge and the words above say the distance. The rules are in [Goals](GOALS.md).

**GPS lost:** the dot turns into a ring and the line stays where it is. **Paused:** the dot shows the pause sign.

**Long runs:** the last three stops are shown one by one, older ones as "km 1 to 18" with their time. Tap or pull to see all. After 6 seconds the line goes back to you.

**Route** shows the drawing of your way in the same place. The app remembers which one you like.

**Lock** keeps the page from reacting to a pocket or to rain. Hold to unlock. Finish always needs a hold.

Each second only the clock and the row you are in are drawn again.

## After the run

- Every kilometre has a bar. Longer means faster: the slowest has 35% of the length, the fastest 100%, the others lie between. All equal: all 70%.
- The last part has its length, "Finish, 200 m".
- Over 10 stops, five are shown first.
- The sentence under the distance compares the part both runs have with your last run of the same kind, up to 90 days ago: "First 4 km 0:40 faster than Tuesday". Less than 5 seconds is the same. If you were slower, it says your place in the plan or when you finished. Interval runs are not compared.
- "New best" needs an earlier time to beat. A time that has to be checked first does not count.

## Progress: one true sentence

Always the first of these that is true:

1. What the chart shows got better. A run time by 1.5%, a lift by 2%, against the month before. If the whole half year moved much more, it is compared with the first month.
2. Another chart got better: run time, your most kilometres in 7 days for 6 weeks, then the main lift.
3. How many of the last 30 days you trained.
4. First days: your first workouts are in.
5. No training for 30 days: how many workouts are behind you, and that an easy one is enough.
6. Only food: on how many of the last 14 days you logged it.

It never says that something went down. The chart shows it.

## Progress: the chart

| Choice | What a stop is |
|---|---|
| 5 km (or another distance) | The best time of each month. The distance is the longest you ran at least 3 times in 90 days, from 1 km to a marathon |
| Km a week | Always 7 days together, the last 7 days at the end. So a week that has just begun does not look like a drop |
| Main lift | The best estimated single lift of each month, to half a kilo, for the exercise you did most in 90 days. Without weights: the most reps |
| Lifted | Always about 30 days together |

- With data in fewer than 3 months it shows weeks.
- Six stops. A month without data has no stop.
- Interval runs, times to check and light workouts are left out.
- Somebody who never runs sees no running chart.
- The dotted line leads to your goal for this distance or lift. The words beside it come from the [goal date](GOALS.md).

The code is in `lib/models/run_line.dart`, `lib/models/progress_line.dart`, `lib/state/progress_line_state.dart`, `lib/widgets/run_live.dart`, `run_done.dart` and `progress_head.dart`.

## Limits

- All limits here (1.5%, 2%, 3 seconds, 90 days) are our own choice, not from a study.
- Nothing here was tried on a real phone or a real run.
- The app cannot follow a saved route or a distance you type in before the run, so those give no finish yet.
