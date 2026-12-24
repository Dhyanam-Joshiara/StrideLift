# Recovery: the app asks, you answer

The recovery chart (Progress, muscle map, Recovery) used to be only a sum. Now it asks how your muscles feel, and your answer counts.

The rules are in `lib/models/soreness.dart`, the questions in `lib/state/soreness_state.dart`, the tests in `test/soreness_test.dart`.

## The question

> How do your legs, chest and arms feel today?
> Fresh, A little sore, Sore, Very sore

- **First day after a workout**, and again on the **second day**, for the muscles you did not call Fresh.
- One card on Home, the same card on the recovery chart. One tap answers for all. Or tap Chest first and answer only for that. The rest stays together, so it is never more than three taps.
- At most three groups: the ones with the most sets. A muscle with only one set is not asked.
- Between 8 and 22 o'clock, and at least 10 hours after the end of the workout.
- Not again on the same day. A missed question is not asked later. If you missed the first day, the second day still comes.
- A muscle you trained again today is not asked.
- **Skip** is quiet for the day. Three skips in a row are quiet for 14 days.
- **It hurts, not muscle soreness** opens a pain note with your last exercise for that muscle. It is not counted as soreness. The weight hints read that note, see [Weight hints](WEIGHT_HINTS.md#pain).
- **At any time:** tap a muscle on the chart and say how it feels. A second answer on the same day replaces the first.

While the question is open, the photo reminder and the race card on Home wait.

You can turn the question off under Recovery, Adjust. There is also a notification at 10 in the morning. It is **off** by default, and the switch is only shown if you already use another reminder.

## What the chart shows

| You see | It means |
|---|---|
| Full colour, "You said on Monday: Sore" | Your answer is the base, up to 3 days, until the next workout for that muscle |
| Paler and hatched, "Estimate" | Calculated from your workouts |
| Paler, not hatched | No workout for that muscle in the last 8 days |

Under the total number stands how much of it you said: "2 of 9 worked muscles from your answers, the rest is an estimate."

## The formula

**1. A workout adds tiredness.** Every working set counts about 1 for its main muscle and half for helping muscles. Hard sets, many reps and heavy weights count a little more, easy ones less.

**2. Tiredness fades.** After `h` hours this is left:

`tiredness = sets × e^(−h / T)`

`T = usual hours / 3 × (0.8 + 0.04 × sets, between 0.8 and 1.5) × your setting × learned speed`

Usual hours: chest and back 60, thighs, glutes and lower back 72, shoulders, neck, biceps and triceps 48, forearms, calves and belly 36. Your setting: Fast 0.75, Normal 1, Slow 1.4.

**3. Recovered** = 1 − tiredness / 8, between 0 and 100 percent.

**4. Your answer replaces the estimate** at that moment, and the curve goes on from there. Workouts before the answer are inside it. Workouts after it are added on top.

| Answer | Recovered | What follows |
|---|---|---|
| Fresh | 100 % | |
| A little sore | 65 % | |
| Sore | 35 % | Weight hints stay at the same weight. Suggested workouts leave the muscle out, with a button to train it anyway |
| Very sore | 15 % | Weight hints offer one step lighter |

**5. The app learns your speed**, for each muscle on its own.

- It only learns if your answer is in another step than the estimate (the steps start at 80, 50 and 25 percent), 10 to 96 hours after the workout.
- It looks for the factor `k` with which the estimate would have been right, at most twice as slow or twice as fast.
- `learned speed = old speed × k^0.15`. So one answer changes the speed by 11 percent at most.
- It always stays between 0.65 and 1.6. The last 40 answers of each muscle are kept.

Tested: a single odd answer moves the chart two days after a workout by less than 4 points. Twelve answers of "Very sore" in a row make that muscle about a third slower or more, and only that muscle.

**Nothing is blocked.** Soreness is advice. You can always start any workout.

## Your data

Answers are saved with your other data and are in backups. Old backups load without them. Deleting all data deletes them too.

## Where this comes from

None of the publications could be opened: the network blocked them. **Everything in this list is only from search summaries**, so check the original before you rely on a detail.

- **When soreness comes.** A review in The Journal of Physiological Sciences, 2015: it usually starts after 12 to 24 hours, is strongest after 24 to 72 hours and is gone within 7 days. A review in Sportverletzung Sportschaden, 2018, says strongest after 48 to 72 hours ([PubMed 30537791](https://pubmed.ncbi.nlm.nih.gov/30537791/)). Vickers, 2001, says 24 to 48 hours ([article](https://rd.springer.com/content/pdf/10.1186/1471-2474-2-5.pdf)). That is why the app asks on the first **and** the second day.
- **Soreness is a weak sign of muscle damage.** Nosaka and others, 2002: the match between soreness and other signs is generally poor ([PubMed 12453160](https://pubmed.ncbi.nlm.nih.gov/12453160/)). That is why it is only advice here.

**Our own choices**, in round numbers and not from a study: the four percentages, the usual hours, the learning step 0.15 and its limits, 3 days, 10 hours, 8 to 22 o'clock, three groups and three skips.

## What it cannot know

- Soreness and strength are not the same. A sore muscle can be strong, a fresh one can be tired.
- "Fresh" on the first day can still turn into soreness on the second. Tap the muscle and say so.
- Sleep, food, stress and illness are not in this number. The weight hints look at them.
- It is no medical advice. If something hurts badly or does not get better, ask a doctor.
