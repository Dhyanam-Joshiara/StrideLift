# Weight hints: how the app suggests the next set

Before the first set of an exercise the workout page can show a small card:

> Last time: 12.5 kg, 3 × 12. **Try 15 kg for the first set, about 5 reps. Then 12.5 kg.**
> The next weight is 20% heavier, a big jump. So only one set.

It is only a suggestion. Your numbers change when you tap **Use this**, and **Undo** brings them back. **Not today** hides it for this workout. **Why?** lists everything it looked at and what it did not know. After **Use this**, or when you tick the first set, the card becomes one line. Tap the line to read the reasons again. If something else has more to say, a number such as **+1** stands beside it. Tap the number to see all hints. On a small screen, or when the page is full, it starts as that one line, so your sets stay in sight. On a very small screen the comparison with last time takes its place after the first set ([how](GOALS.md)). You can turn it off in Settings, Training, Weight hints.

The rules are in `lib/models/next_set_advice.dart`. What goes into them is collected in `lib/state/next_set_state.dart`.

If you train the same exercise on [different machines](MACHINES.md), a hint looks only at sets done on the machine you are on now. A machine you have never used gets no hint.

## The seven answers

| Answer | When |
|---|---|
| **Next weight for the first set only** | Every set last time reached the top of your rep range, or you rated your effort and had reps left |
| **Next weight for every set** | Last time you tried the next weight in the first set and reached at least the bottom of your range |
| **One or two more reps** | Some sets are still below the top of the range, or the next weight is too far away |
| **The same as last time** | One thing says you are tired, or the exercise comes much later in the workout, or you did not do it for 28 days |
| **A bit lighter** | Two or more things say you are tired, or one of them strongly |
| **First time back** | No workout for 14 days or more |
| **Go lighter or swap** | You wrote about pain the last time you did this exercise. This one comes before all others |

It never goes up by more than one step, and it never goes up without a reason.

## Your rep range

1. If your routine has a plan for the exercise ("8 to 10 reps"), that is the range.
2. Otherwise it is read from the most reps you did in a set in your last 12 workouts with it.

| Most reps | Range used |
|---|---|
| up to 5 | 3 to 5 |
| 6 to 8 | 5 to 8 |
| 9 to 12 | 8 to 12 |
| 13 to 15 | 10 to 15 |
| 16 to 20 | 12 to 20 |
| more | 20 to 30 |

## The next weight

- On barbell exercises every weight is the whole weight with the bar, and nothing below the bar is suggested. If your last weights are below the bar, the app first asks whether you counted only the plates ([how](BAR_WEIGHT.md)).
- One step is your own weight step in Settings, or the next pair of dumbbells or the next plate on the machine if you listed them. On assisted machines a step is less help.
- The reps come from the Epley sum: `weight × (1 + reps / 30)`. For 12.5 kg × 12 that gives 17.5, so 15 kg should go about 5 times.
- If fewer than **3 reps** are expected, the app asks for more reps first and does not suggest the weight.
- After a try that was too heavy, the next target is **one rep more than that try**: 2 reps with 15 kg last time means about 3 now. After a try with only 1 rep it asks for more reps with your usual weight first.
- **Different weights in one exercise** (40, 50, 60 kg): every set keeps its own weight. "Lighter" and "back after a break" also count from each set's own weight.
- If the step is more than **10 percent**, the card says so. Small dumbbells often jump 20 to 50 percent.
- A try "did not work" when it gave fewer than 3 reps, or no more reps than the try before. After **two** of those in the last 4 workouts the hint stays at your weight and adds reps, up to 8 more than the range.
- Lighter parts of a set ("10 kg × 8, then 8 kg × 4") do not count as reaching the range. Only the first part does.

## How the day looks

Only things you logged are used. What is not logged is **unknown, never bad**. The card works for people who log only workouts.

| Looked at | One point | Two points |
|---|---|---|
| Sleep, average of the last 2 nights | 1 hour or more below your usual | 2 hours or more below your usual, or under 5 hours. Also when only last night was under 5 hours and at least half an hour below your usual |
| Last night rated Bad or Awful, whatever the hours | yes, unless the hours already count | |
| Energy today (five faces, one tap), otherwise mood today, otherwise yesterday (then the card says yesterday) | Low | Awful (today only) |
| "Tired", "Sore", "Pain" or "Slept badly" chosen with your mood ("Slept badly" only if no night is logged, so a night never counts twice) | yes | |
| Recovery of the muscle. If you said how it feels, your answer counts ([how](RECOVERY.md)) | below 40 percent, or "Sore" | below 20 percent, or "Very sore" |
| Run or sport in the last days, for leg exercises. Not used if you said how the muscle feels | a lot | |
| Hard training days in a row (lifting, runs, harder sports) | | 6 or more |
| Much more training than usual in the last days | yes, unless the row already counts | |
| [Lifestyle notes](LIFESTYLE.md#what-it-does-to-the-ready-score-and-the-workout) of yesterday and today | 3 drinks or more, or weed today | 6 drinks or more, or both |
| Body weight, last 3 weeks | falling 1 percent a week or more | |
| Food yesterday, against your goal | 50 to 70 percent | |

- **0 points:** the normal rules above.
- **1 point:** same as last time.
- **2 or more:** one step lighter. If one step is more than 15 percent, the weight stays and each set gets 2 reps fewer.

**A night is more than its hours.** A night you rated Bad or Awful is a bad night, and the card never calls such sleep fine. The [ready score](READY.md) on Home uses the same points, so the two never disagree. It follows the same rule for words: "Slept well" needs 7 hours or more, a rating of Okay or better, and no "Woke up often" or "Nightmares". Without a rating only the hours are said, for example "7h 50m of sleep".

**Naps count** as part of the day's sleep. A nap without a night leaves the night unknown ([rule](MOOD_AND_SLEEP.md#naps-and-a-second-sleep)).

**Your usual sleep** is the middle value of the nights 3 to 30 days ago, if at least 5 are known. Until then 7 hours is used, and the card says so.

**Food** below 50 percent of the goal, or fewer than 3 entries, looks like a day that was not logged completely, so it is ignored. Food and body weight are never used for people who told My plan about an eating disorder, or who hid calories or weight.

**Place in the workout.** If the exercise comes 2 or more places later than last time, the hint stays at the same weight and says that a rep or two less is normal.

## After a break

| No workout for | Suggested weight |
|---|---|
| 14 to 27 days | about 90 percent |
| 28 to 89 days | about 80 percent |
| 90 days or more | about 70 percent |

It is rounded to a weight you can load and never goes below the empty bar. If nothing lighter is possible, you get fewer reps instead.

## When it never adds weight

- A sick day in the last 3 days, or an injury day in the last 8 days, today included. "Unwell" chosen with today's mood counts as a sick day.
- You told My plan about a heart condition, or My plan or the Cycle page about a pregnancy.
- You wrote about pain (see below).

The card then says that the same again is a good plan, or how to go lighter. It gives no medical advice.

## Pain

The app reads the notes of your sets from the last time you did the exercise, and the notes about this exercise in your notebook since that day. A note marked as pain always counts.

- It knows words like pain, hurts, ache, injury, sprain, twinge, and Hindi words in both scripts: dard, dukh, chot, moch, taklif, दर्द, दुख, चोट, मोच, तकलीफ.
- "No pain", "pain free", "dard nahi" and similar are understood. If a sentence is unclear, it counts as pain.
- The card says: "You wrote about pain last time. Go lighter, or swap this exercise. Stop if it hurts."
- **Go lighter** takes one step off every set, after the tap, with Undo. If there is no lighter weight, it takes 2 reps off.
- **Swap** opens the list of other exercises.
- Nothing asks for more in this exercise that day: no record line, no next target. If you write about pain during the workout, the record line goes at once.
- If one of your own progression rules would go up, it stays at last time's numbers. Wave cycles keep their plan, but the card still offers to go lighter.

## The record line

"1 more rep would be a record here" (at this weight) can stand under your next set. It always agrees with the hint. It is hidden for the whole workout when the hint says the same, lighter, or back after a break, after a note about pain, on sick and injury days, and in a light workout.

## One voice with progression rules

The app already had progression rules (add weight, add reps, waves and more). They are off unless you turn them on.

- **You turned a rule on:** the rule decides and fills in the numbers, as before. The hint is silent. It speaks only on a tired day or in the cases above, to say that staying at last time's weight is fine. After a note about pain it offers to go lighter or swap. While it speaks, the rule's own "Next" line is hidden, so there is never a second target.
- **You set the exercise to "by hand":** no hint.
- **Light week or light workout, and workouts added later:** no hint.

## Where the numbers come from

None of the publications could be opened in full while this was written. The network blocked them. The statements below come from their abstracts and from search summaries, so check the original before you rely on a detail.

- **Reps first, then a small step.** The American College of Sports Medicine (2009) suggests 2 to 10 percent more weight when you can do one or two reps more than planned. The hint uses 10 percent as the line between a normal and a big step. [PubMed 19204579](https://pubmed.ncbi.nlm.nih.gov/19204579/). ACSM published an update in 2026 ([PMC12965823](https://pmc.ncbi.nlm.nih.gov/articles/PMC12965823)). We did not find out whether it keeps this number.
- **Adding reps works too.** Plotkin and others (2022): 43 trained adults added either weight or reps for 8 weeks. Both ways worked. [PeerJ 14142](https://peerj.com/articles/14142)
- **Rep ranges are flexible.** Schoenfeld and others (2021): muscle can grow over a wide range of reps, and heavy sets help most with maximum strength. [PMC7927075](https://pmc.ncbi.nlm.nih.gov/articles/PMC7927075/)
- **Sleep.** Craven and others (2022): performance was about 7.6 percent lower on average after 6 hours or less, with very large differences between studies. [PMC9584849](https://pmc.ncbi.nlm.nih.gov/articles/PMC9584849/). Knowles and others (2018): one bad night did little to strength, several short nights lowered it in big lifts. The studies were of moderate or weak quality. [PubMed 29422383](https://pubmed.ncbi.nlm.nih.gov/29422383/). That is why a slightly short night only means "stay", not "go lighter".
- **7 hours.** The American Academy of Sleep Medicine and the Sleep Research Society (2015) recommend 7 hours or more for adults. [PMC4434546](https://pmc.ncbi.nlm.nih.gov/articles/PMC4434546/)
- **Order of exercises.** Simão and others (2012) reviewed it: fewer reps are done when an exercise comes later. We have this from a second-hand summary. [Springer](https://link.springer.com/article/10.2165%2F11597240-000000000-00000)
- **Breaks.** Bosquet and others (2013) put 103 studies together: strength falls more the longer the break. [Wiley, doi 10.1111/sms.12047](https://doi.org/10.1111/sms.12047). Other reviews say most strength is kept for about 3 to 4 weeks. The hint is more careful than that because muscles get sore more easily after a break.
- **Losing weight fast.** Garthe and others (2011): athletes who lost 0.7 percent a week did better in strength and muscle than those who lost 1.4 percent. 1 percent is our line between them. [PubMed 21558571](https://pubmed.ncbi.nlm.nih.gov/21558571/)
- **The Epley sum** comes from a coaching chart, not from a study. It is a fair guess up to about 10 reps and gets worse above that.

**Our own choices**, in round numbers and not from a study: the points, 1 and 2 hours of sleep, 40 and 20 percent recovery, 3 reps as the least for a try, two tries, two places later, 14, 28 and 90 days, and the 90, 80 and 70 percent.

## What it cannot know

- How well you did the reps, how long you rested, or how it felt. Rating your effort helps.
- Whether your gym has the next weight. List your dumbbells and machine plates to help it.
- Pain, illness or medicine you did not write down.
- That a set went badly because the gym was full or you were in a hurry.
- Watches and phones guess sleep. A wrong night gives a wrong hint.

You know your body best.
