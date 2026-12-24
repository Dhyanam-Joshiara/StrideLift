# Parts of a muscle

A muscle such as the shoulder has more than one part. Two exercises can train the front and the side and leave out the back. StrideLift counts the parts and can offer an exercise for the one that got no work. It only suggests. Nothing changes without a tap.

The rules are in `lib/models/muscle_parts.dart`, the tests in `test/muscle_parts_test.dart` and `test/part_repeat_test.dart`.

## The parts

| Group | Parts the app looks for | Parts it only counts |
|---|---|---|
| Chest | middle, upper | lower |
| Shoulders | front, side, back | |
| Back | sides (lats), middle (between the shoulder blades), lower back | top (shrugs) |
| Biceps | front of the upper arm | side of the upper arm, forearm |
| Triceps | outer part, inner part (long head) | |
| Legs | front of the thigh, back of the thigh, glutes, calf | inner thigh, side of the hip, lower calf |
| Core | front, sides | |

"Only counts" means: you see the sets, but the app never says that part is missing.

## How sets are counted

- A set counts **1** for the part it mainly works.
- A set counts **half** for a part that helps.
- Small effects are left out.
- Warm-up sets, cardio, sports and stretching do not count.

| Exercise | Counts 1 | Counts half |
|---|---|---|
| Flat bench press, push-up | middle chest | lower chest, front shoulder, outer triceps |
| Incline press, decline push-up | upper chest | middle chest, front shoulder, outer triceps |
| Dip, decline press | lower chest | middle chest, front shoulder, outer triceps |
| Overhead press | front shoulder | side shoulder, outer triceps |
| Lateral raise, upright row | side shoulder | upright row: top of the back |
| Reverse fly, rear raise | back shoulder | middle back |
| Face pull, band pull-apart | middle back and back shoulder | |
| Pulldown, pull-up | sides of the back | middle back, biceps |
| Row | middle back | sides of the back, back shoulder, biceps |
| One-arm row | sides of the back | middle back, back shoulder, biceps |
| Overhead triceps extension | long part | outer part |
| Pushdown, kickback | outer part | |
| Lying triceps extension | outer part | long part |
| Squat, leg press, lunge | front of the thigh | glutes |
| Romanian deadlift, good morning | back of the thigh | glutes, lower back |
| Deadlift | glutes | lower back, front and back of the thigh, top of the back |
| Hip thrust | glutes | back of the thigh |
| Standing calf raise | calf | lower calf |
| Seated calf raise | lower calf | |

If you set your own muscle details for an exercise, those are used instead of these rules.

## Three times the same part

This is the main rule. The third exercise **of the day** with the same main part gets an answer at once:

> Three exercises for the middle chest today. The upper chest had none yet.

- All workouts of the day count together, so three short workouts with one exercise each are three.
- It counts what is planned in the open workout, so a routine with three flat presses says it at the first one.
- It speaks even if the missing part was trained this week. Then it says when: "The upper chest was last on Monday."
- If the other part of the same muscle only helped along, it says "only helped". That is quiet if the part had its own exercise in the last 7 days.
- Parts of a **neighbouring** muscle (back of the thigh after three squats, lower back after three pulldowns) are only named if they got less than 2 sets in the last 7 days and no other routine of the same plan trains them.
- With a split, a muscle that has its own day is never called missing on another day.
- If all parts are done, nothing is shown.

You get one or two exercises that fit. **Swap** replaces one you have not started, **Add, keep all** adds it, **Not now** hides it.

The same line stands above the start button when you pick exercises yourself, and above the list in the routine editor. Your own routines are never changed without a tap.

## When a part is missing with fewer exercises

All of this must be true:

1. You trained that muscle with at least two exercises.
2. At least one other part got 1.5 sets or more.
3. The missing part got less than 1.5 sets in this workout, and less than 2 sets together with the other workouts of the last 7 days.

This comes on the last exercise, when you open "Add exercise", or after the workout.

## When the app speaks

- **During the workout** the line stands under the name of the exercise, where you see it without scrolling. On a small screen it is one line, tap it for the exercises.
- **Order:** a note about pain first, then the weight hint, then this. It is not lost: it comes as soon as the weight hint is answered or the first set is ticked.
- **After the workout**: "Next time" puts the exercise into your next workout with that muscle. You can take it out there. It is forgotten after 21 days.

**When it is quiet**

- After "Not now" for the whole workout, and for that part until the end of the day.
- In a routine, "Not now" holds for that routine for good.
- After three times "Not now" in a row, for 14 days. One exception: if you do three exercises for one part on **two more days** after that and the missing part gets nothing, it asks once more. Another "Not now" starts the 14 days again.
- "Do not show this" turns it off, and Settings turns it on again.
- People who say they never trained get only the "three times" line in their first three workouts, with easy exercises.
- Logging a past workout gives no tips.

The exercises offered must fit your place and equipment, your level (no advanced ones until you have trained a while) and never be one you hid from suggestions. If the planned time is nearly over, it offers 2 sets instead of 3.

## Why it was silent before 1.10

Played through as real workouts on a 360 x 780 screen, with version 1.9.0:

| Situation | What the app said | Why |
|---|---|---|
| Three flat chest exercises, added one by one | A tip, but **below the edge of the screen** | It stood under the sets. You had to scroll to see it. This was so in every case below too |
| The same as a routine | The same tip, also below the edge | Same |
| Three front shoulder exercises | A tip, below the edge | Same |
| Three flat chest exercises, incline press three days ago | Nothing | A part trained in the last 7 days was never called missing. Someone who trains regularly almost never saw a tip |
| Three short workouts on one day | Nothing | Each workout was looked at alone |
| Exercises you did before | Nothing until the first set was ticked | The weight hint speaks first. After it, the tip came below the edge |
| Third exercise already started | "Middle chest is done", not that it was the third | Swapping needed an exercise that was not started |
| Beginner, first three workouts | Nothing | Quiet on purpose |
| Three times "Not now" before | Nothing for 14 days | Quiet on purpose |
| Split day, on the last exercise | A tip for a muscle that has its own day | The split was not looked at |
| Ready-made plans for push-ups and pistol squats | Three to five exercises for one part | The plans were made that way |

## Workouts the app builds

The first exercise is a common one. Each next one goes to a part that is still open, also looking at the last 7 days. With 40 minutes for one muscle group all parts are covered in one workout. With 20 minutes they are covered over two workouts in a week. This is tested for shoulders, back, chest, arms and legs, with a full gym, with dumbbells only and with nothing.

No workout the app builds has three exercises for one part while another part of the chosen muscles has none of its own. This is tested for every muscle, every split day and every ready-made plan. For this, the push-up plan (levels 3 to 5) got a decline push-up, and the pistol squat plan got one exercise for the back of the thigh and one for the calf. If there is no fitting exercise, the workout gets more sets instead of a third copy. Plans you already added stay as they are.

## Where you see it

Progress, muscle map, tap a muscle: sets for each part over the same days as the map above it. On "Week" that is this week, on "30 days" the last 30 days, and the heading says which. (The suggestions after a workout still look at the last 7 days.)

## What was corrected in the data

- Front raises were read as exercises for the back of the shoulder, because "front raise" ends in "t raise".
- "Explosive High Pull-up" was read as an upright row, "Side Plank Hip Dip" as a dip, and "Dragon Flag" as a side plank.
- These exercises had no part or a wrong one and now have a fixed rule: Bench Pull-ups, Bodyweight Tricep Extension, Scapula Dips, Scapular Pull-up, Weighted Arm Circles, Step-down, Barbell Push Press, Kettlebell Clean and Press, Bird Dog, Plank Shoulder Tap, Bicycle Crunch, Cross-Body Crunch, Side Plank Hip Adduction, Barbell One Arm Snatch, Kettlebell Halo, Seal Jack, Quick Feet.
- Scapular Push-up, Cable Internal Rotation and Basic Toe Touch count for no part here, because none of the parts above fits them.

These corrections come from how the exercise is done and from the muscle list already in the app, not from a study of each exercise.

## Sources

- Bench angle: the upper chest was most active at 30 degrees, the middle and lower chest at a flat bench, 30 people. Rodríguez-Ridao and others, 2020. https://pmc.ncbi.nlm.nih.gov/articles/PMC7579505
- Shoulder: the overhead press led for the front, lateral raise and overhead press for the side, 13 men. Campos and others, 2020. https://pmc.ncbi.nlm.nih.gov/articles/PMC7706677
- Back of the shoulder: the reverse fly machine worked it more than a seated row or a pulldown, 12 men. Franke and others, 2015. https://pubmed.ncbi.nlm.nih.gov/24947920/
- Triceps: more growth, most of all in the long head, with the arm overhead, 21 adults. Maeo and others, 2023. https://pubmed.ncbi.nlm.nih.gov/35819335/
- Calf: standing raises grew the calf muscle more, the lower calf grew about the same, 14 adults. Kinoshita and others, 2023. https://pmc.ncbi.nlm.nih.gov/articles/PMC10753835

## Limits

- "Half" for helping muscles, 1.5 sets and 2 sets are simple rules we chose. They are not measured values.
- The studies are small, and most measured muscle activity, not growth.
- A flat press also works the upper chest somewhat, and a lateral raise the back of the shoulder. The app leaves this out, so it can ask for a part that did get a little work.
- Own exercises are read by their name and main muscle. A name the app does not know counts for the usual part of that muscle.
- This is no medical advice, and skipping a part in one week is fine.
