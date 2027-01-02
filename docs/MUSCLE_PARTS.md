# Parts of a muscle

A muscle such as the shoulder has more than one part. Two exercises can train the front and the side and leave out the back. StrideLift counts the parts and can offer an exercise for the one that got no work. It only suggests. Nothing changes without a tap.

The rules are in `lib/models/muscle_parts.dart`, the tests in `test/muscle_parts_test.dart` and `test/part_repeat_test.dart`.

## The parts

| Group | Parts the app looks for | Parts it only counts |
|---|---|---|
| Chest | middle, upper | lower |
| Shoulders | front, side, back | |
| Back | sides (lats), middle (between the shoulder blades), lower back | top (shrugs) |
| Biceps | front of the upper arm | side of the upper arm (named after three curls), forearm |
| Triceps | outer part, inner part (long head) | |
| Legs | front of the thigh, back of the thigh, glutes, calf | inner thigh; side of the hip and lower calf (named after three exercises for the glutes or the calf) |
| Core | front, sides | |

"Only counts" means: you see the sets, but the app does not say that part is missing. Three of them are an exception since 1.15.2: after three exercises for the part beside it, and only if nothing more important is missing and it had no exercise of its own for 7 days.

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
| Lateral raise, upright row | side shoulder | upright row: upper back |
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
| Deadlift | glutes | lower back, front and back of the thigh, upper back |
| Hip thrust | glutes | back of the thigh |
| Standing calf raise | calf | lower calf |
| Seated calf raise | lower calf | |

If you set your own muscle details for an exercise, those are used instead of these rules.

## Three times the same part

This is the main rule. The third exercise **of the day** with the same main part gets an answer at once:

> Three exercises for the middle chest today. The upper chest had none yet.

- All workouts of the day count together, so three short workouts with one exercise each are three. The same exercise done twice a day is one.
- It counts what is planned in the open workout, so a routine with three flat presses says it at the first one.
- It speaks even if the missing part was trained this week. Then it says when: "The upper chest was last on Monday."
- If the other part of the same muscle only helped along, it says "only helped". That is quiet if the part had its own exercise in the last 7 days.
- Parts of a **neighbouring** muscle (back of the thigh after three squats, lower back after three pulldowns) are only named if they got less than 2 sets in the last 7 days and no other routine of the same plan trains them.
- With a split, a muscle that has its own day is never called missing on another day.
- If all parts are done, nothing is shown.

You get one or two exercises that fit. **Swap** replaces one you have not started, **Add, keep all** adds it, **Not now** hides it.

The same line stands above the start button when you pick exercises yourself, and above the list in the routine editor. Your own routines are never changed without a tap.

## Two exercises for the same part

The second exercise of the day with the same main part gets an answer too, but only when another part of the **same muscle** has had nothing at all:

> Two exercises for the upper chest today. The lower chest had none yet.

All of this must be true:

1. Two exercises of the day have this main part.
2. Another part of the same muscle has not had a single set, not even as a helper. For the chest this also looks at the lower chest, which is otherwise only counted.
3. That part had no exercise of its own in the last 7 days. In the routine editor: no other routine of the same plan has one.

So a flat press with an incline press is quiet, two rows are quiet (the sides of the back helped), and two presses with a triceps pushdown never speak about another muscle. Neighbouring muscles still need three exercises.

- **Swap**, **Add, keep all** and **Not now** work as above. It stands above the start button before the workout, in the routine editor, and during the workout once you open or add the second exercise.
- **Not now** hides this part's two-exercise line for 28 days (in a routine: for that routine for good). The three-exercise rule is not affected by these 28 days.
- It is quiet when tips are off or paused, in the first three workouts of someone who never trained, and it is never shown after the workout.
- The workouts the app builds itself do not set it off. This is tested.

## When a part is missing with fewer exercises

All of this must be true:

1. You trained that muscle with at least two exercises.
2. At least one other part got 1.5 sets or more.
3. The missing part got less than 1.5 sets in this workout, and less than 2 sets together with the other workouts of the last 7 days.

This comes on the last exercise, when you open "Add exercise", or after the workout.

## When the app speaks

- **During the workout** one line stands above your sets, where you see it without scrolling. Tap it for the exercises.
- **Order:** a note about pain first, then the weight hint, then this. While an exercise can still be swapped, the line stands right under the weight hint, because after the first set it would be too late (since 1.15.2; on a very small screen it waits behind "+1"). Otherwise it comes as soon as the weight hint is answered or the first set is ticked.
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

Under the numbers, "See the parts on the body" opens the same picture as on the exercise page, coloured by sets.

## The drawings

There are two figures, a man and a woman, each from the front and the back. The app uses the one that fits the sex in the profile. If nobody entered a sex, the large picture asks quietly "Show: Man / Woman". "Body picture" in the general settings has the same choice: automatic, man, woman. This choice changes only the picture. It never fills in the profile, so no calculation changes.

The exercise page shows the body with the parts beside it: "works most", "helps" and, after "Show all parts", "little or no work". Tap the body to open it large. The heading says how many parts the muscle has. The list shows each part with its real name and whether the exercise "works most" there, "helps", or gives it "little or no work". Tapping a part on the picture or in the list marks it in both places. Screen readers can choose the parts too.

| Colour | Meaning |
|---|---|
| Yellow | the exercise works most here (counts 1) |
| Blue | helps (counts half) |
| Pale | the rest of the same muscle |
| Grey | another muscle |

If the app does not know the part, the whole muscle is coloured, as before.

### Muscle, number of parts, names

| Muscle | Parts | Plain name | Real name | Drawn |
|---|---|---|---|---|
| Chest | 3 | Upper chest | Pectoralis major, clavicular part | yes |
| | | Middle chest | Pectoralis major, sternocostal part | yes |
| | | Lower chest | Pectoralis major, abdominal part | yes |
| | | | Pectoralis minor | underneath |
| Shoulders | 3 | Front of the shoulder | Anterior deltoid | yes |
| | | Side of the shoulder | Lateral deltoid | yes |
| | | Back of the shoulder | Posterior deltoid | yes |
| | | | Rotator cuff: supraspinatus, infraspinatus, teres minor, subscapularis | underneath |
| Back | 4 | Upper back | Upper trapezius | yes |
| | | Middle of the back | Middle and lower trapezius, rhomboids | yes, the rhomboids lie under the trapezius |
| | | Sides of the back | Latissimus dorsi, teres major | yes |
| | | Lower back | Erector spinae | yes |
| | | | Quadratus lumborum, lumbar multifidus, levator scapulae | underneath |
| Biceps | 2 | Front of the upper arm | Biceps brachii | yes |
| | | Side of the upper arm | Brachialis | yes, only the edge that can be seen |
| Forearm | 1 | Forearm | Brachioradialis, wrist flexors and extensors | yes |
| Triceps | 3 | Inner back of the upper arm | Triceps brachii, long head | yes |
| | | Outer back of the upper arm | Triceps brachii, lateral head | yes |
| | | Back of the arm, near the elbow | Triceps brachii, medial head | yes, only the lower part |
| Quads | 4 | Middle of the front thigh | Rectus femoris | yes |
| | | Outer side of the front thigh | Vastus lateralis | yes |
| | | Front thigh, above the knee | Vastus medialis | yes |
| | | Inner thigh | Hip adductors | yes |
| | | | Vastus intermedius | underneath |
| Hamstrings | 2 | Outer back of the thigh | Biceps femoris | yes |
| | | Inner back of the thigh | Semitendinosus, semimembranosus | yes |
| Glutes | 2 | Glutes | Gluteus maximus | yes |
| | | Side of the hip | Gluteus medius | yes |
| | | | Gluteus minimus, deep hip rotators | underneath |
| Calves | 3 | Outer calf | Gastrocnemius, lateral head | yes |
| | | Inner calf | Gastrocnemius, medial head | yes |
| | | Lower calf | Soleus | yes, only the part that can be seen |
| Core | 2 | Front of the belly | Rectus abdominis | yes |
| | | Sides of the belly | Abdominal obliques | yes |
| | | | Transversus abdominis, hip flexors | underneath |

If the detailed list of an exercise names a muscle from the last column, the picture says "Underneath, not on the picture".

These are drawing areas. Sets are still counted in the 24 parts from the top of this page. The three triceps heads, the front and back thigh and the calf are drawn finer than they are counted. An exercise claims a finer area only when its detailed list names it. Otherwise the whole part is coloured.

### What is simplified

- The borders between the parts are simplified. In a real body the fibres run into each other, and people differ.
- The shin on the front of the leg belongs to no part and stays pale. No exercise rule here counts it.
- The back view was corrected with this version for both figures: the middle of the back (below the shoulder line) now belongs to "Back" instead of "Trapezius", the side of the hip to "Glutes" and a small piece of the waist to "Obliques". The heat map colours them that way too.
- The line drawings of the exercises themselves are unchanged.

The shapes come from small scripts in `tools/body/`. The tests in `test/body_areas_test.dart` check that every part has an area, lies inside its muscle, leaves no gap and is the same on both sides.

## What was corrected in the data

- Front raises were read as exercises for the back of the shoulder, because "front raise" ends in "t raise".
- "Explosive High Pull-up" was read as an upright row, "Side Plank Hip Dip" as a dip, and "Dragon Flag" as a side plank.
- These exercises had no part or a wrong one and now have a fixed rule: Bench Pull-ups, Bodyweight Tricep Extension, Scapula Dips, Scapular Pull-up, Weighted Arm Circles, Step-down, Barbell Push Press, Kettlebell Clean and Press, Bird Dog, Plank Shoulder Tap, Bicycle Crunch, Cross-Body Crunch, Side Plank Hip Adduction, Barbell One Arm Snatch, Kettlebell Halo, Seal Jack, Quick Feet.
- Scapular Push-up, Cable Internal Rotation, Cable External Rotation and Basic Toe Touch count for no part here, because none of the parts above fits them.

These corrections come from how the exercise is done and from the muscle list already in the app, not from a study of each exercise.

## Sources

- Bench angle: the upper chest was most active at 30 degrees, the middle and lower chest at a flat bench, 30 people. Rodríguez-Ridao and others, 2020. https://pmc.ncbi.nlm.nih.gov/articles/PMC7579505
- Shoulder: the overhead press led for the front, lateral raise and overhead press for the side, 13 men. Campos and others, 2020. https://pmc.ncbi.nlm.nih.gov/articles/PMC7706677
- Back of the shoulder: the reverse fly machine worked it more than a seated row or a pulldown, 12 men. Franke and others, 2015. https://pubmed.ncbi.nlm.nih.gov/24947920/
- Triceps: more growth, most of all in the long head, with the arm overhead, 21 adults. Maeo and others, 2023. https://pubmed.ncbi.nlm.nih.gov/35819335/
- Calf: standing raises grew the calf muscle more, the lower calf grew about the same, 14 adults. Kinoshita and others, 2023. https://pmc.ncbi.nlm.nih.gov/articles/PMC10753835

Names and layers of the muscles, StatPearls (NCBI Bookshelf). These pages could not be opened while this was written, only their search summaries were read, so treat this as a first check:

- Chest, three parts: https://www.ncbi.nlm.nih.gov/books/NBK545241/ . Another StatPearls page counts two heads and sees the lower part as one of the sections of the second: https://www.ncbi.nlm.nih.gov/books/NBK525991/
- Triceps, three heads: https://www.ncbi.nlm.nih.gov/books/NBK536996/
- Front of the thigh, vastus intermedius under the rectus femoris: https://www.ncbi.nlm.nih.gov/books/NBK500008/
- Back of the thigh: https://www.ncbi.nlm.nih.gov/books/NBK554598/
- Calf, two heads with the soleus under them: https://www.ncbi.nlm.nih.gov/books/NBK532946/
- Trapezius in three groups of fibres: https://www.ncbi.nlm.nih.gov/books/NBK518994/ . Rhomboids under it: https://www.ncbi.nlm.nih.gov/books/NBK534856/
- Shoulder, upper arm (brachialis) and hip were not covered by the summaries. They follow general anatomy and the muscle list already in the app.

## Limits

- "Half" for helping muscles, 1.5 sets and 2 sets are simple rules we chose. They are not measured values.
- The studies are small, and most measured muscle activity, not growth.
- A flat press also works the upper chest somewhat, and a lateral raise the back of the shoulder. The app leaves this out, so it can ask for a part that did get a little work.
- Own exercises are read by their name and main muscle. A name the app does not know counts for the usual part of that muscle.
- This is no medical advice, and skipping a part in one week is fine.
