# Mood and sleep: what the app asks on each step

You pick one of five faces. Each face then asks its own question, with its own answers. You can pick none, one or many. The rules are in `lib/models/wellness.dart`, the page parts in `lib/widgets/day_answers.dart`, the big face in `lib/widgets/day_head.dart`, the colours in `lib/theme/mood_scale.dart`, the tests in `test/lifestyle_mood_test.dart`. Naps and their rule are [below](#naps-and-a-second-sleep).

## What the page asks first

The big face asks for what is missing today:

| Known today | The face asks |
|---|---|
| Nothing, before noon | How did you sleep? A tap on a face opens the sleep page with that face chosen |
| Nothing, from noon on | How do you feel today? |
| Only the mood | How did you sleep? |
| Only the night, or both | How do you feel today? |

The other question is always one row below. The page takes the colour of the answer, from red to green. Without an answer it is blue and the face has no mouth. The seven small faces are the moods of the last seven days, a dashed circle is a day without one. Bedtime reminder and sleep goal are behind the three dots. The goal also stands below the 14 days.

## Mood

| Step | Question | Answers |
|---|---|---|
| 1 Awful | What is weighing on you? | Sad, Stressed, Anxious, Lonely, Tired, Argument, Unwell, Pain, Money worries |
| 2 Low | What pulled you down today? | Tired, Stressed, Anxious, Sore, Slept badly, Work or studies, Argument, Lonely, Money worries |
| 3 Okay | What was in your day? | Calm, Got things done, Good company, Busy day, Tired, Stressed, Bored, Sore |
| 4 Good | What went well today? | Calm, Focused, Energised, Got things done, Good company, Good workout, Slept well, Time outside |
| 5 Great | What made it great? | Energised, Proud, Good company, Good workout, Relaxed, Had fun, Slept well, Thankful |

Only under **More**: Good news, Angry.

## Sleep

| Step | Question | Answers |
|---|---|---|
| 1 Awful | What kept you awake? | Woke up often, Took long to fall asleep, Nightmares, Stress, Too hot, Noise, Toilet, Mosquitoes, Alcohol |
| 2 Bad | What got in the way? | Woke up often, Took long to fall asleep, Too hot, Noise, Stress, Late screen, Late meal, Late tea or coffee, Alcohol |
| 3 Okay | What was your night like? | Slept through, Woke up rested, Quiet room, Woke up often, Took long to fall asleep, Late screen, Late tea or coffee, Stress, Alcohol |
| 4 Good | What went well? | Fell asleep fast, Slept through, Woke up rested, Quiet room, Cool room, Usual bedtime, Calm mind |
| 5 Great | What helped you sleep so well? | Fell asleep fast, Woke up rested, Slept through, Quiet room, Cool room, Calm mind, Went to bed early, Active day |

Only under **More**: Snoring, Pain or unwell, Child was awake.

Before a face is chosen for a night, the app asks "Anything about the night?" with the answers of step 3.

**More** shows all other answers and lets you add your own word (up to 24 letters).

## Naps and a second sleep

After the night is logged, the sleep window and Sleep & mood have one button: **Add a nap**. 20 min, 30 min, 1 h and 1 h 30 are one tap. **Own time** takes both clocks, also for a second long sleep after a shift. If you only had a nap, the link is at the bottom of the empty sleep window. A tap on a nap changes or removes it, with Undo.

The rule is in one file, `lib/models/day_sleep.dart`, with tests in `test/naps_test.dart`:

1. A sleep belongs to the day you wake up.
2. The **main sleep** is the longest one you logged as sleep. If two are equally long, the first. Under 3 hours, what you add is a nap and never the main sleep. What you logged with "How did you sleep?" is a sleep, however short.
3. **Your sleep of the day is the main sleep plus everything else.** 4h 30m in the morning and 3h 30m in the evening are 8 hours.
4. The same minute never counts twice. If new times overlap a sleep you logged, the app asks: change the times, or make it one sleep.
5. **A nap alone is not a night.** The night then stays unknown, and unknown is not bad. The app does not say "slept 1 hour, go easy".

| Uses the whole day | Uses only the main sleep |
|---|---|
| Hours you see, average, sleep missed, [ready score](READY.md), [weight hints](WEIGHT_HINTS.md), What works for you, missions, own challenge, reports, lifestyle comparisons | Usual bedtime and how regular it is, the bedtime reminder, the medals for nights, "How did you sleep?" and its answers |

Why: your body gets the hours of the whole day, so advice about training looks at all of them. A bedtime or a medal for 30 nights is about nights. A nap at 3 pm would make a regular sleeper look irregular, and naps could be tapped in for a medal.

If a second sleep is longer than the first, it becomes the main one. The first keeps its face and answers and is still in the list.

In the 14 days a nap is the lighter part on top of the bar. In the list it is a small line below the night.

**From your phone or watch (Health Connect).** Pieces less than an hour apart are one night, the time awake between them is not counted. The longest block of 3 hours or more is the night, the others are naps. If the longest is shorter than 3 hours, there was only a nap. What you typed always wins: a typed night replaces the night of the phone, a typed nap replaces its naps. A nap only the phone knows is added to a typed night if the times do not overlap. A second long sleep only the phone knows is not added to a typed night, because the typed times may just be a little off.

**When it does not arrive.** Where sleep is typed, one quiet line says where last night came from, or why nothing came (not allowed, switched off, nothing shared yet, only short sleeps) with one button that helps. People without Health Connect see nothing, and so does who switched sleep off. The app reads on every start and return, and while last night is missing it looks again after 20 seconds, 1 and 3 minutes, only while it is open. A night you type starts from the times of the phone, if it has them, and Home does not ask how you slept when the phone already told. Restoring a backup leaves the switches of this phone on. Code in `lib/widgets/sleep_source.dart`, tests in `test/sleep_health_test.dart`.

**Older app versions** show the main sleep and leave out naps. 3 hours, 1 hour and the four nap lengths are our own round numbers.

**"Day starts" still ends at 6 am.** Sleep does not need it: a sleep from 8 am to 2 pm already belongs to one day. We tried 10 am, and it broke things: workouts done at 7 am moved to the day before, also in the past (three weeks with 3, 3, 3 workouts became 1, 3, 3, 2, so a streak can break), and a reminder for 8 am came one day late.

## Changing the face

- Answers that also exist on the new step stay. Your own words always stay.
- The others go. One line says how many, with **Undo**. Undo brings back the old face and all answers.

## Old entries

Every answer from earlier versions still exists and is shown in old entries. An older app version that reads a new backup leaves out the mood answers it does not know, and shows the short inner name of new sleep answers. Nothing else is lost.

## What the answers do

| Answer | Effect |
|---|---|
| Tired, Sore, Pain, Slept badly (mood) | Count as "tired" for the [next weight](WEIGHT_HINTS.md). "Slept badly" counts only when no night is logged, so one bad night is not counted twice |
| Unwell (mood) | Counts as a sick day for the next weight |
| Woke up often, Nightmares, Mosquitoes, Child was awake (sleep) | The [ready score](READY.md) does not say "Slept well" for that night |
| Alcohol (sleep) | Fills in the evening before in [Lifestyle](LIFESTYLE.md), if you use it |
| Energised, Proud, Had fun, Slept well, Relaxed | Grouped as "good" in the code. Nothing uses this yet |

Reports and the workout CSV do not contain mood or sleep answers.

## The colours

One order from bad to good, the same in the picker, the 14-day chart and the lists of nights and moods, in light and dark.

- On Sleep & mood, in its sheets and in the Evening minute: five faces in full colour on the colour of the answer. The chosen one is white and larger, with a bold word.
- In the questions around a workout: a soft tint with a ring when not chosen, the full colour with a ring and a bold word when chosen. The table is about these.
- Without any colour the scale still works: every face has a different mouth, and the word stands below it. Screen readers say the word.
- Step 5 is a wide smile. It was a wink before.

Contrast of eyes and mouth against the face (4.5 is the usual minimum for text):

| Step | Colour | Chosen | Not chosen, dark | Not chosen, light |
|---|---|---|---|---|
| 1 | red `#EF5B5B` | 5.6 | 8.7 | 11.6 |
| 2 | orange `#FF9340` | 8.5 | 6.9 | 13.7 |
| 3 | yellow `#FFD338` | 13.0 | 5.3 | 16.0 |
| 4 | light green `#A6D854` | 11.2 | 5.7 | 15.2 |
| 5 | green `#34B870` | 7.3 | 7.3 | 13.0 |

The disc against its card is 5.0 to 11.5 in dark. In light it is only 1.4 to 3.3, because yellow on white is always weak. That is why chosen faces have a dark edge and the dark eyes and mouth carry the meaning. A test checks the numbers in the table.

## On hard days

- Step 1 for mood shows one quiet line: "Some days are heavy. Talking to someone you trust can help." Below it is a small link: "In India: call Tele-MANAS 14416, free, day and night". It opens the phone app with the number filled in and never calls by itself. If there is no phone app, the number is shown.
- If the last 5 logged moods are all step 1, all within 10 days, and the newest is from today or yesterday, a calm card on Sleep & mood suggests talking to someone you trust or a doctor, with the Tele-MANAS line. Closing it hides it for 14 days. It never shows on Home and never as a notification.
- The number 5 is our own choice, not a medical limit. The app does not diagnose.

## Removing

A mood can be removed on Sleep & mood and in the sheet of any day. A night or a nap can be deleted in its sheet. All offer Undo.

## Sources

None of the answers is a health claim. The one phone number comes from pages opened on 24 December 2026:

| What | Page |
|---|---|
| Tele-MANAS: "A toll-free, 24/7 helpline number (14416) has been set up across the country", choice of language | Ministry of Health and Family Welfare, pib.gov.in, release 1866498 (10 October 2022) |
| Toll-free 14416 confirmed again | pib.gov.in, release 2022057 (2024) |

The service's own site, telemanas.mohfw.gov.in, could not be opened: its security certificate did not check out, and we did not switch the check off.
