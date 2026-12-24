# Parts of a muscle

A muscle such as the shoulder has more than one part. Two exercises can train the front and the side and leave out the back. StrideLift counts the parts and can offer an exercise for the one that got no work. It only suggests. Nothing changes without a tap.

The rules are in `lib/models/muscle_parts.dart`, the tests in `test/muscle_parts_test.dart`.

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

## When a part is missing

All of this must be true:

1. You trained that muscle with at least two exercises.
2. At least one other part got 1.5 sets or more.
3. The missing part got less than 1.5 sets in this workout, and less than 2 sets together with the other workouts of the last 7 days.

So a part you trained on another day is not called missing.

## When the app speaks

- **During the workout**, on the last exercise or when you open "Add exercise". It shows one line and one or two exercises.
- **Swap**: when three exercises have the same main part and another part is missing, it offers to swap one you have not started.
- **After the workout**: "Next time" puts the exercise into your next workout with that muscle. You can take it out there. It is forgotten after 21 days.

It shows one tip per workout. After "Not now" it is quiet for that workout. After three times "Not now" in a row it is quiet for 14 days. "Do not show this" turns it off, and Settings turns it on again. People who say they never trained get no tips in their first three workouts, and logging a past workout gives none.

The exercises offered must fit your place and equipment, your level (no advanced ones until you have trained a while) and never be one you hid from suggestions. If the planned time is nearly over, it offers 2 sets instead of 3. If you are well over it, it waits for the result page.

## Workouts the app builds

The first exercise is a common one. Each next one goes to a part that is still open, also looking at the last 7 days. With 40 minutes for one muscle group all parts are covered in one workout. With 20 minutes they are covered over two workouts in a week. This is tested for shoulders, back, chest, arms and legs, with a full gym, with dumbbells only and with nothing.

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
