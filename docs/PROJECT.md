# Project log

The one place that says where StrideLift stands: what we are building, what was decided and why, what is still open, and what is waiting for a decision. Newest entries first in every list.

**How to use it:** the owner decides, the log remembers. Every bug, change and idea is written here first. Nothing is built until the owner has picked it.

## Now

| | |
|---|---|
| Newest published version | 1.12.0 (29 December 2026) |
| Language | English only. Other languages stay in the code, hidden |
| Goal | Track, motivate and grow better, for ordinary people |

## Version 1.8.0: what was asked for (published)

| # | Wish | Status |
|---|---|---|
| 1 | A guide tour for Food, the + button, Progress and Profile, like the one on Home | Built and tested |
| 2 | More ingredients: masalas, salt, green chili, spice powders | Built: 41 new ones, one tap to add. Built and tested |
| 3 | Lower the weight inside the same set (10 kg x 8, then 8 kg x 4) | Built and tested |
| 4 | Body drawings in the middle and symmetric. Check the same everywhere else | Built. The back figure was 5 percent off, the front 7 percent. Three rows of unequal tiles fixed too |
| 5 | Share picture where every muscle group has its own colour | Built and tested |
| 6 | Suggest an exercise for the part of a muscle that was missed, such as the back of the shoulder ([the rules](MUSCLE_PARTS.md)) | Built and tested |
| 7 | Progress reports after a week, a month, 3, 6, 9 and 12 months ([how](REPORTS.md)) | Built and tested |
| 8 | Hints for the next weight, based on last time, energy, sleep and rest ([the rules](WEIGHT_HINTS.md)) | Built and tested |
| 9 | Data must survive uninstalling: automatic backups and an easy way back ([how](BACKUPS.md)) | Built. Needs a check on a real phone |
| 10 | Beginners are not offered a 20 kg barbell bench press | Built and tested |
| 11 | Hide the other languages, delete nothing | Built: one switch, `kEnglishOnly` in `lib/language_config.dart` |
| 12 | Afterwards: a full test as a new user, reported before anything is changed | Done. See [the findings](#findings-of-the-new-user-test-of-180) |
| 13 | A list of good features from other open source apps | Ready, see [ideas](#ideas-waiting-for-a-decision) |

## Findings of the new user test of 1.8.0

Two testers, four imaginary people, 23 December 2026. No crash. **The owner picked all of them on 24 December. All are fixed, and a third tester repeated the original steps in the app.** F29 is done for the words the testers listed.

| # | What | How bad |
|---|---|---|
| F1 | After a note about pain the hint says "The same again is a good plan today", with "1 more rep would be a record" below it | High |
| F2 | People who told My plan about an eating disorder and hid calories still see them on meal cards, the food window, Home and saved meals. A running fast goes on | High |
| F3 | "Clear meal" deletes at once and the Undo message never appears. The same code pattern is in seven places | High |
| F4 | The first share picture cuts the time: "45:00" becomes "45:0" | High |
| F5 | Logging a past workout: "All sets done" on the first exercise ticks every exercise. At Finish the big button saves sets that were not done | High |
| F6 | The page of a finished workout shows old numbers after a change, and still shows a deleted workout | High |
| F7 | "Slept well" after a night rated Awful, because only the hours count | High |
| F8 | "rice" shows raw rice first and cooked rice near the end. "cooked rice" finds nothing | High |
| F9 | An own dish is logged as one row per ingredient, and nobody asks how many servings it makes | Medium |
| F10 | Short messages are cut: "Turn them on in Se..." | Medium |
| F11 | A wrong backup file shows a green tick and no reason | Medium |
| F12 | After a failed try of 2 reps the hint says "about 5 reps" and "aim for one more" | Medium |
| F13 | "Weeks in a row" is 3 in the report and 12 on Home. One easy week gives "The last weeks were quieter" | Medium |
| F14 | After ticking a set the rest timer covers "Went lighter", and the button already means the next set | Medium |
| F15 | The advice card on Home does not follow a new mood until the app is reloaded | Medium |
| F16 | A beginner's Home card says "Chest and arms", but Start opens the whole-body workout | Medium |
| F17 | The running plan ticks Thursday's run after a run on Wednesday | Medium |
| F18 | A ready-made plan makes two routines with the same name, and is added without a look inside | Medium |
| F19 | A half-written note is lost when going back | Medium |
| F20 | On the first exercise the cards push the sets off the screen | Medium |
| F21 | One tap on salt adds a whole teaspoon. Oil has no teaspoon | Medium |
| F22 | Missing foods: lauki, karela, turai, arbi, kathal, methi leaves, coconut water, tea leaves, achar. "capsicum" finds nothing | Medium |
| F23 | Weekly, monthly and 3 month reports have no close button | Low |
| F24 | "Large" text is only 12 percent larger | Medium |
| F25 | After skipping the start, the profile page shows Male, 28, 175 cm, 75 kg as if they were real | Medium |
| F26 | The length of a run can be changed only in steps of 5 minutes | Medium |
| F27 | "3 new medals. All that effort added up" right after the first start | Low |
| F28 | Screen readers: muscles on the drawing cannot be chosen, and some switches and buttons have no name | Medium |
| F29 | About 25 confusing words, with better ones | Low |
| F31 | "4 times a week" is already selected when a new person sets the weekly goal (was O3) | Low |
| F32 | Ready-made routines give beginners barbell lifts (was O10) | Medium |
| F30 | Small ones: text for pyramids, two time spans on the muscle map, 9999999 kg accepted, a lighter part can be heavier, titles and dates cut, start and end time mixed on share pictures | Low |

## Version 1.16.0: built 1 January 2027

**Asked for by the owner:** breathing for workouts, breathing for mindfulness with a psychedelic, shamanic kind, yoga, and a check that the app stays fast with all the new things.

- **Breathing** had four rhythms inside Recovery. Now it is a page with 13, see [BREATHING.md](BREATHING.md). The shamanic one is short and gentle on purpose: the real sessions last hours and need a trained person, and fast breathing is dangerous with some illnesses.
- **Yoga** could only be logged. Now there are seven guided flows and twelve new poses, see [YOGA.md](YOGA.md). No yoga teacher has checked the flows yet.

**Speed.** Measured with two years of data (418 workouts, 104 runs, 730 nights), once with 1.15.2 and once with this version, twice each, in the test program on a computer. That is much slower than the finished app on a phone, so only the comparison counts. Milliseconds:

| Page | Open, before | Open, now | After a change, before | After a change, now |
|---|---|---|---|---|
| Sleep and mood | 172 | 61 | 135 | 27 |
| History | 150 | 53 | 19 | 14 |
| Food | 76 | 51 | 51 | 33 |
| Profile | 79 | 68 | 30 | 17 |
| Home | 82 | 84 | 45 | 29 |
| Progress | 59 | 54 | 27 | 18 |
| Exercises | 142 | 138 | 32 | 35 |

- **Why it was slow:** some pages searched through all nights or all exercises again for every single row. Now each is looked up once, and the result is kept until something changes (`_remember`, `WatchedList`). `test/speed_test.dart` checks that nothing old is ever shown.
- **Not faster:** the start of the app, and opening Home and Exercises. There the time goes into drawing, not into calculating.
- **Scrolling:** about 2 ms a step on most pages and 9 ms in the exercise list, with 16 ms allowed. The first time the muscle map comes into view takes up to 27 ms in the test program.
- **Not checked:** a real phone. None can be connected here.

## Version 1.15.2: built 31 December 2026 and 1 January 2027

**Found by the owner on the phone**, after the first friend had joined:

- **Chat.** The frame of the app already makes room for the keyboard, and the chat page did it a second time. The page became too short, so "Send" lay outside of it and could not be tapped. No test had opened the keyboard there; now one does, for the chat, the group chat and the form for joining.
- **White pictures.** A photo in the feed is a JPEG, which has no see-through parts, so they became white. The ground is now chosen by the colour of the words.

- **Another machine.** A reverse fly machine with fewer pulleys needed 12 kg instead of 22.5. The question "Another machine today?" stayed away, because only the heaviest set was compared, and the sets still to come held the usual 31.5 kg. Those sets did not follow either.
- **Same part of a muscle, checked on request.** It worked, but with exercises done before it was folded behind "+1" until the first set, too late to swap. Three curls gave no tip.

**Lifestyle, asked for on 1 January 2027:** dots that go from blue over yellow to red with the amount, and habits that change the score and the workout.

- The page was neutral on purpose until now: no red, nothing used elsewhere. The owner decided otherwise for the colours and the score. It can be switched off on the page.
- **Masturbation is the one exception.** It was asked for too, but nine studies found no effect on strength or fitness, so a fixed deduction would be wrong. It counts when the person's own notes show worse sleep or mood.
- The app still never names a habit outside of its page.

**Guides for new people, asked for on 1 January 2027:** tips were single sentences, and a new person never saw the ones of past versions. Now there are ten guides with four steps each. A test checks that every button a guide names exists under that name.

**Asked for by the owner:** share the workout picture to the feed from its own page. The button "My feed" is in the shared row of share buttons, so medals, streak, recap and reports have it too. It shows only for people who joined Friends. The post starts without the numbers of the workout, because the picture already says them; one tap adds them.

## Version 1.15.1: published 31 December 2026, files checked

**What went wrong with 1.15.0:** the release was made before the pull request was merged, so GitHub built the old code from `main` under the new number. Phones downloaded it, installed it and still said 1.14.1, again and again.

**Fixed for good:** a release now stops within seconds when its number differs from the version in the code (`tools/check_tag.sh`), so nothing wrong gets attached. The command to publish merges the pull request first and goes on only when that worked. A new number was used instead of replacing 1.15.0, so every phone sees it at once.

**Asked for by the owner:** more than one quick pick, and cardio. The quick picks replaced each other although the sheet said "mix freely"; now they add up. Cardio was there, but below all muscles, and the machines of the gym could not be reached from this sheet at all.

**Filter for parts of a muscle, asked for by the owner** (example: only the lower back). The app already knew for each exercise which part it trains most and which only helps, so the filter uses that. Only 3 exercises are made for the lower back, but 32 more train it, such as deadlifts and good mornings; they follow under "Also works lower back", easier ones first. The body areas stand in a row of their own in the exercise list, because a filter behind a button is not found.

## Version 1.15.0: built 31 December 2026

**Asked for:** make Friends more visible, so that people feel connected, with a section of its own; and store the backup in the Google account used for Friends.

**Asked for in addition:** the Google account for the backup right after the setup, before the app opens, and a ready message to invite friends by WhatsApp and other apps.

**Feed, asked for on 31 December 2026:** share a post that friends see, like on Instagram, to motivate each other.

- **What is in a post:** the numbers of one workout or run, the muscles as a figure, up to 300 characters and one photo. Everything is chosen each time, nothing is posted by itself.
- **Who sees it:** accepted friends only, not groups and not friends of friends. The rules of the database check this, also for the photo. A friend sees how many people clapped, not who.
- **Photos for free:** the photo storage of Firebase needs the paid plan since February 2026. So a photo is made small on the phone (at most 200 KB, 1080 px) and kept next to the post in the database. The place where it was taken is removed. 1 GB is enough for about 4,000 photos at the same time.
- **30 days:** the database lets nobody but the owner read an older post, and the app of the owner deletes it. This keeps the free space free and the feed fresh. Ten posts a day at most, counted by the database too, so a self-made program cannot fill it up.
- **Checked by the two test users:** 14 points. Fixed: a deleted post stayed on the phones of friends, 30 days was only a rule of the app, a second post of the same person could not be reported, a lost answer could post twice, claps stayed after deleting the account, a giant picture could crash a phone, the Post button was out of sight, the feed began too far down. Left: a photo is not copied into a report, so look at reports soon.
- **Comments are left out for now.** A comment is seen by people who are not friends with each other, so it needs its own rules for blocking and reporting. "Write a message" opens the chat instead.

**Setup:** the backup is the last step, so nobody meets Google before knowing the app. It can be skipped, because the app promises to work without an account. Friends stays a step of its own, because it shares data with others and has an age limit.

**Invitation:** the message can be pasted back as a whole into "Code from a friend"; the app finds the code in it. Reddit and Snapchat are left out as direct buttons: a code belongs to people you know.

**Design:** Friends has its own colour, plum, as food has green and lifting has red. The week is drawn as a race on track lanes, the motif of the app, because a place next to a friend says more than a table. The card on Home shows it without a tap. The words are about people and stay neutral: "1 workout behind Rohan", never "you must catch up". Who does not share a number is not counted.

**Limits:** the card comes after the first workout, not before, so that the first day stays calm. "Not now" hides it for good. Under 16 nothing points to Friends. The bottom bar did not get a sixth button: it does not fit on a small phone.

**Two test users,** Kiran (beginner, small phone, large text) and Fatima (careful with data), found 18 points. Fixed: joining again ignored numbers that were switched off in the form, the button that looked broken, who sees what comes before the ticks, a kinder line after a workout, longer names, a badge instead of a number that looked like a count of friends, "each" instead of "together" in the challenge text, sign-in needed shown on Home, and clear words about what the backup holds. Kept: the backup switch is on when joining, because Google asks for it once more anyway.

**Backup:** Google asks for the Drive folder separately, so there is one extra question the first time. The address is read from the sign-in when needed and never saved.

## Version 1.14.1: published 31 December 2026, joining confirmed on the owner's phone

**Found by the owner on a real phone:** after picking the Google account, joining Friends showed a turning circle and nothing else. The app waited for Google's account window without a time limit. The likely reason: the Google project had no Android client for the app, because the setup guide wrongly said it was already there. Confirmed: with the client, joining works.

**Built:** a time limit that only counts while the app is in front, a second way to sign in (the one Google Drive backup uses), and a message with the exact step on the page.

## Version 1.14.0: published 31 December 2026

**Asked for:** friends with Google sign-in, a leaderboard and chat. First the base, then decide what to add.

**Decided by the owner:** Firebase, from 16 years, chat with friends from the start.

**Built:** Friends, groups and chat were written for 1.6.0 and are now switched on. New: the age limit also looks at the age in the profile, texts say plainly what is stored where, and chat can be switched off with one value without losing cheers ([setup and care](FRIENDS_SETUP.md)).

**Checked:** 72 tests of the database rules and the real app code against a simulated Firebase. The three values were checked with Google. Not yet: two real phones (O75).

## Version 1.13.0: published 31 December 2026

30 December 2026. The owner trained and ate with 1.12.0 for a day.

| # | Request | Cause found | Status |
|---|---|---|---|
| 1 | "I had the same meal, just one more thing, but I was not able to add or remove in the saved meals" | Inside a saved meal on the plate there was no way to add. A food from the search landed beside it. "Repeat from another day" logged at once | Done: "Add a food" inside the meal, repeating comes to the plate first, ingredients open with one tap. See [FOOD_LOGGING.md](FOOD_LOGGING.md) |
| 2 | More detail in the drawings, on the whole person | The body had only a few lines | Done: face, hair, shoulders, back, arms, knees, calves, and fibre lines in the working muscle |
| 3 | Yellow and blue like on the 2D picture | The drawings had one colour | Done: the app writes down which part works most and which helps, the drawings use exactly that |
| 4 | "Look at the hand movements and position, they are not correct, for many exercises" | The hand was placed by numbers and the forearm came in from any side, so the wrist broke. Fingers did not close, the thumb did nothing, and small lines of the hand were dropped | Done, see below |

**Hands and arms, measured.** Every hand in all 525 drawings was compared with what a real wrist, forearm and elbow can do. Before: 188 drawings with the wrist bent too far sideways, 290 with it bent too far back or in, 24 with an arm passing through the body. Now the hand closes round its real handle, the wrist follows the forearm and the elbow gives way. What is left are positions that really look like that, such as a push-up or the human flag. Drawn anew by hand: landmine rotation, kettlebell halo, hack squat, cossack squat, sissy squat, running arms, the plate in the weighted push-up. All were looked at in two moments.

**The same muscles everywhere.** Comparing the drawing with the 2D picture in the running app showed a gap: in 262 drawings a helper muscle was missing, for example the forearms in pull-ups and curls or the hamstrings in squats. The list beside the 2D picture and the legend did not name them either. Now drawing, 2D picture, list and legend follow one rule, and a test checks it for every exercise. In heel touches, scapula dips and the scapular pull-up the main muscle was only half coloured, fixed as well. In the weighted crunch the plate hid the abs, so it is seen from another side.

**Two test users, 30 December 2026.** Kiran (lifts five times a week, the same Indian meals with small changes) and Fatima, 52 (first day in the app, woman's figure, light mode, small phone with very large text). They compared 79 drawings with their steps and did all saved meal jobs by hand. Food: every total was right and a saved meal never changed by itself. Fixed from their notes:

- The woman's ponytail stood up like a horn when she lies face down or bends forward. Hair now has weight: it hangs, rests on neck and back, and follows the head. 155 drawings
- The shoulder colour reached into the armpit when the arm goes up, and on the woman the back colour reached onto the chest. 215 and 94 drawings
- Kettlebell halo, bird dog, seal jack, fast feet and the one-arm snatch had no yellow at all. The main muscle is now always yellow, on the 2D picture too
- Rope pushdown: hands with real fingers round the rope. Ring dip, ring support and ring L-sit: the straps join the rings. Standing quad stretch: only the stretched leg is yellow, and the back is no longer named
- 18 movement arrows with a hook or a kink, among them the scapular push-up that pointed sideways
- The legend said "None" although blue was painted, because helping parts of the main muscle were not named
- A tap on an ingredient of a saved meal opens that ingredient, not the whole editor
- Calories from 1,000 have a comma everywhere
- Small phone with large text: the barcode button stays beside the search, results are in sight above the keyboard, the title says "Add to" and the name of the meal, and "Update the saved meal" is no longer cut

## Version 1.12.0: published 29 December 2026

29 December 2026. The owner trained with the app and sent nine points.

| # | Request | Cause found | Status |
|---|---|---|---|
| 1 | No map behind the path of a run or ride | The app never had a map, it only draws the path | Done, see [MAPS.md](MAPS.md). OpenStreetMap, asked once |
| 2 | "This week": one line for each kind of workout | All sports share one line | Done: one line for the gym and one for each sport, at most four |
| 3 | Cable exercises are missing, for example the high to low chest press | Only 3 cable exercises for the chest | Done: 26 exercises added |
| 4 | Another cable machine shows other weights for the same exercise | The app keeps one history for each exercise | Done, see [MACHINES.md](MACHINES.md). Only wheels that move with the weights count |
| 5 | Exercise drawings: unclear method, not steady, man and woman | Three separate drawings take turns, so the body jumps | Done: all 530 exercises have a new drawing, each with a man and a woman, made from a real 3D body, see [`tools/figure`](../tools/figure/README.md). The owner: "This videos are so much better". Every one was looked at in its start, middle and end position. The 26 sports keep an icon. While drawing, mistakes in the exercise list were found and corrected: steps of 5 exercises, one main muscle, and 4 exercises that shared a drawing of another one |
| 6 | Sleep from Samsung Health no longer arrives by itself | Not certain yet. If nothing arrives the app does not say so | Fixed: Home asked for a night the phone already had, and saving it replaced the phone. The app now says where a night came from or what is missing |
| 7 | Suggested exercises were not the usual ones | A planned muscle day is always filled with suggestions | Done, see [USUAL_WORKOUT.md](USUAL_WORKOUT.md) |
| 8 | Warm-up, workout and cool-down should flow | They were three separate places | Done as in the five approved pictures, see [WORKOUT_FLOW.md](WORKOUT_FLOW.md) |
| 9 | Warn when two exercises train the same part | The warning came only at three | Done, see [MUSCLE_PARTS.md](MUSCLE_PARTS.md) |

**Two test users, 29 December 2026.** Aarav (gym five times a week, badminton, runs) and Neha (first weeks in the gym, woman's figure, small phone with very large text). Closing the app in the middle never lost anything, the usual workout came back exactly, machine weights and records were right. Fixed from their notes:

- Six drawings: Standing Cable Chest Press, Rope and Cable Triceps Pushdown, Scapular Push-up, Hanging Leg Raise, Bird Dog. With 22 one-arm exercises only the working arm is coloured
- "First time you did this workout" appeared only because the machine was new
- After "Start empty" the chosen exercises stand on top
- A search for "cable" no longer brings barbell exercises first
- The question about leaving out the warm-up no longer pushes the first set off the screen
- Beginners no longer read "Train as last time" before their first workout
- The countdown, Home and the small bar name the warm-up move while it runs

Found by us while looking: in the browser version all drawings were torn apart, because browsers calculate negative numbers differently. Tests on a phone or computer cannot see that.

## Version 1.11.0: published 28 December 2026

Published files checked: version 142, right signing key, update file.


28 December 2026. The owner used 1.10.0 on the phone. "The UI/UX and the design of the app is really good here. So we wont be changing much here", but everything should be easier. Exactly two test users check this version.

| # | Request | Status |
|---|---|---|
| 1 | Food: too many plus signs. A saved meal must be changeable for one day | Done: one add button, one list "On your plate", see [FOOD_LOGGING.md](FOOD_LOGGING.md) |
| 2 | Exercise names and drawings must agree | Done. All 527 were looked at: 31 renamed, 20 main muscles corrected, 3 machines added, 19 drawings corrected. Tests keep names, steps and drawings together |
| 3 | The weight of the bar is missing on barbell exercises | Done, see [BAR_WEIGHT.md](BAR_WEIGHT.md) |
| 4 | The last block of a finished workout was hidden by the phone's buttons | Fixed. A test checks the bottom of 40 pages |
| A | About 20 everyday foods | Done: 49, with fasting foods |
| B | The workout page says "last time" only once | Done |
| C | Naps and a second sleep in a day | Done |
| D | App lock | Not wanted |
| E | One name for the upper back | Done |
| F | "Fasting today": one meal on Mondays, one meal or fruits and fasting food on Ekadashi | Done, see [FASTING_DAYS.md](FASTING_DAYS.md) |

**Two test users, 28 December 2026.** Vikram (gym, badminton, fasting on Mondays and Ekadashi) and Sunita (beginner, small phone, very large text, night shifts). The approved points worked for both. Fixed from their notes:

- The search closed the keyboard after the first letter when food was on the plate or the text was very large
- "Your usual lunch?" repeated a one-time change instead of the saved meal
- The example sentence could be logged by accident
- A kept plate showed grams instead of pieces after a restart
- The first weight stayed at 20 kg after a lighter bar was picked
- The day's calories could differ by 1 between Food, Home and reports. A day is now everywhere the sum of its rounded lines
- "Best 40 kg" was an estimate and did not say so
- Fasting days were hard to find for a new person: now also in Settings, with fasting foods offered in the food window
- Badminton asked for a distance

Taps: first typed meal 3, the same meal again 1 to 3, a saved meal with one roti less 4.

## Version 1.10.0: published

Final commit of the code: `e29cc6ef`. 3,282 tests passed on 25 December 2026. The signed files are version codes 132 and 131. Published by the owner on 25 December 2026. Both files and `update.json` were downloaded again and checked: right key, right version, matching checksums.

Asked for on 24 December 2026.

| # | Wish | Status |
|---|---|---|
| 1 | See on the muscle picture which part of a muscle is worked, not only as text ([all parts](MUSCLE_PARTS.md)) | Built: 29 areas on both bodies, with a list of worked and unworked parts. Built and tested |
| 2 | After the same part three times in a day, suggest another part. Check why the app stayed silent | Built. It stayed silent because the tip stood below the edge of a normal phone screen, and because it looked at one workout at a time. Built and tested |
| 3 | A real woman's body for women, so they are comfortable and see their own muscles | Built: a new woman's body everywhere in the app. The 473 exercise drawings still show men, see O39 |
| 4 | Period log with all phases (period, follicular, ovulation, luteal) ([how](CYCLE.md)) | Built and tested |
| 5 | Lifestyle block: alcohol, cigarettes, weed, masturbation ([how](LIFESTYLE.md)) | Built and tested |
| 6 | Mood and sleep ask different things on each step from 1 to 5, and the colours of the scale are clear ([all answers](MOOD_AND_SLEEP.md)) | Built and tested |
| 7 | The recovery chart asks how the body feels after one day and after two days, instead of only assuming ([how](RECOVERY.md)) | Built and tested |
| 8 | The own profile picture in the bottom bar | Built, with tests. Tablets show it in the side bar |
| 9 | Ideas that make people want to come back | "Start building all": I11 to I17. Goal date and beat your last time are built ([how](GOALS.md)). Missions and levels are built too ([how](MISSIONS.md)). Ready score, what works for you and evening minute are built ([how](READY.md)). All seven wait for the new look and the full test |
| 10 | A better design | Picked: a mix of the best pieces. Home: race number (C), week as lines (E), what is next (B). Workout: big rest clock (B), lanes (C). Run: a line with a stop for every kilometre (E). Food: thali (C), same again (B), fuel stops (E). Progress: a sentence (B), line charts with running first (E), auto-rickshaws and laps (C). Sleep and mood: the big face (C) with red to green. 39 own icons everywhere. Built: 24 screens, dark and light |
| 11 | Straighten the yellow race card on Home. A few more screens for the final design | Done: the card is straight, 12 more screens are drawn (24 in all) |
| 12 | Training programmes for 5 km, 10 km, half marathon, marathon, Hyrox and Ironman ([every week](RACES.md)) | Built: 10 programmes in one place, with a live view for Hyrox sessions. No coach has checked them, the app says so. Built and tested |
| 13 | Ten new-user tests with people of different ages and needs, then fix everything they find | Done, see [the findings](#findings-of-the-ten-new-users-of-1100) |

## Findings of the ten new users of 1.10.0

25 December 2026. Ten made-up people between 16 and 63 with different aims, each played by a tester in the browser. No crash, no lost data. The owner asked for everything to be fixed without asking first, for this version only. **Everything in the table is fixed, with tests.**

| Who | The most important finding |
|---|---|
| Riya, 16, beginner | Fasting, 800 kcal a day and a goal weight of 38 kg were possible at 16 |
| Arjun, 24, lifter | Small ones: set numbers after warm-ups, "93.69635 lb" |
| Meera, 29, runner | Auto-pause did not work on planned easy runs. "Start anyway" began with 100 minutes |
| Kabir, 33, hybrid athlete | A finished strength day could be moved and planned twice. A bike ride counted as lifting. 750 m of swimming became 750 km |
| Sana, 31, after a baby break | "Pregnancy" on the period page was known only to the missions |
| Rakesh, 45, wants to lose weight | My plan never asked about blood pressure or medicines |
| Lakshmi, 63, small phone, large text | "Nothing logged is lost" was not true when removing an exercise. Back disappeared on scrolled pages |
| Dev, 38, shift worker | A medal said "Awesome!" after a low mood |
| Priya, 27, only a mat | Plans for a mat contained pull-ups. Unnamed buttons for the screen reader |
| Tom, 41, two years of data | Nothing lost, faster than before. Level 50 became 25 without a word |

### Second check

Two new testers repeated the findings on the repaired app without believing that anything was fixed. 71 repairs were confirmed. They tried to get around the safety rules at 16, with 800 kcal, with a 38 kg goal, with a pregnancy and with high blood pressure, and could not. What they still found is fixed too:

- Back stays in sight on every page after scrolling (tested on eight pages at 320 x 640 with the largest text)
- A planned workout that was missed stays on the week line as an open ring
- Calendars start on the first day of the week chosen in Settings
- The year alone is enough for a birthday. When it could be 17 or 18, the app takes the younger age
- Circuits offer only what fits the equipment, and search says what is missing
- The monthly look back fits a small phone with large text
- A set and the plate calculator suggest the same plates
- A running fast ends when somebody says they are pregnant. One started later with a doctor's yes goes on
- The ready score shows a number only when three of its four parts are known

## Version 1.9.0: published

| # | Wish | Status |
|---|---|---|
| 1 | Type a meal in one line: "2 roti, 1 katori dal, curd" becomes a list to check and save (idea I2, [how](ONE_LINE_MEALS.md)) | Built. The last 30 new lines: no mistake without a mark. The last score on 50 lines: 41 right |
| 2 | Auto-pause for walks and runs, with a switch (idea I3, [how](AUTO_PAUSE.md)) | Built. Tested with made-up tracks only, needs a real run |
| 3 | Barcode scanner inside the app, instead of sending people to another app (idea I4, [how](BARCODES.md)) | Built. Needs a real camera and the real food list |

## Findings of the new user test of 1.9.0

One tester, one imaginary person, 24 December 2026. No crash. 58 of 69 typed meals were right (84 percent), and the barcode answers were handled well. **The owner picked all of them on 24 December. All are fixed.**

| # | What | How bad |
|---|---|---|
| G1 | A cooking word after an amount becomes a food: "2 eggs 100g paneer roasted" adds a papad without a warning, "chicken breast 150g boiled" adds rice | High |
| G2 | Values a pack does not give are "not known" on its page, but count as 0 in the diary, the day total and own dishes, without a note | High |
| G3 | "coke" becomes Sponge Cake. The food list has no soft drinks | High |
| G4 | "bread butter 2 slice" gives 2 slices of butter, "peanut butter 2 tbsp on 2 brown bread" gives 1 tablespoon, and numbered lists are read as amounts | Medium |
| G5 | "chai biscuit", "coffee without sugar" and "veg fried rice and manchurian" find nothing at all | Medium |
| G6 | "cold coffee", "pizza slice", "protein shake" and "omelette 2 egg" are read wrongly (was O33) | Medium |
| G7 | No cooked dish for lauki, karela, methi, palak, tinda, turai and capsicum, so "2 roti lauki" says not found (was O32) | Medium |
| G8 | People may not notice that a whole meal can be typed: the example in the search box changes every 4 seconds | Medium |
| G9 | After logging a typed meal for yesterday's dinner, the page still says "Add to lunch" | Low |
| G10 | On a very small phone with Extra large text the search box shows only the last 3 words | Low |
| G11 | Small texts: "1 x 1 bar", "Waiting for the internet" although the internet worked, the switch for the lookup sits under "Screen" | Low |
| G12 | A changed amount is lost when going back from the list, and a corrected match is remembered even after Undo | Low |

## Decisions

| Date | Decision | Why |
|---|---|---|
| 28 Dec 2026 | A set's weight always means bar and plates. The app says so, and old numbers can be corrected with undo | The owner logged only the plates |
| 28 Dec 2026 | Wrong drawing: the drawing is corrected. Wrong name: the exercise is renamed, and the old name still finds it | Old workouts keep their meaning |
| 28 Dec 2026 | Ekadashi is calculated in the app from sun and moon, and every date can be moved by a day | Calendars differ, and the app works offline |
| 28 Dec 2026 | A fixed fasting day, like every Monday, counts by itself. Only "Ask me each time" asks | The person has said it once |
| 28 Dec 2026 | "Day starts at" stays at 6 am at most | A later start moved morning workouts to the day before, also in past weeks |
| 28 Dec 2026 | Main sleep is the longest one. Under 3 hours it is a nap | One simple rule for shift workers and everybody else |
| 28 Dec 2026 | The bar of a Smith machine is not counted until the person sets it | These bars differ a lot |
| 28 Dec 2026 | No kind of fasting day that asks for no food or no water at all | Safety |
| 25 Dec 2026 | Under 18: no calorie cut, no fasting, no goal weight, no supplement ideas. One rule file for all doors (`food_rules.dart`) | A tester of 16 could fast and set 800 kcal. The old doors existed in 1.9.0 too |
| 25 Dec 2026 | Under 18 the Ramadan mode is off as well. To be confirmed by the owner | It belongs to fasting |
| 25 Dec 2026 | A teenager can note what a doctor prescribed, without any suggestions | Iron or vitamin D must not be locked out |
| 25 Dec 2026 | High blood pressure or regular medicines leads to the gentle pace and the doctor line, not to the rules for a heart condition | Careful without locking people out |
| 25 Dec 2026 | A pregnancy counts everywhere, whether told on the period page or in My plan. Other pages only say "an answer you gave" | Safe and private |
| 25 Dec 2026 | After a low mood no medal and no level is celebrated until a better day | Kindness |
| 25 Dec 2026 | Levels are new: 30 levels. Who had more than 25 before is told so once | Honest instead of silent |
| 24 Dec 2026 | One night under 5 hours is enough for "go lighter", in the ready score and in the weight hints | The average of two nights hid it |
| 24 Dec 2026 | Levels count showing up, not weight. Nobody starts below the level they had before | Beginners can win too, and nothing is ever taken away |
| 24 Dec 2026 | The mix design is approved. The race card on Home stands straight | Picked by the owner |
| 24 Dec 2026 | Hyrox and Ironman are named only to say which race a programme prepares for, without logos, and with "not connected with" | They are trademarks of others |
| 24 Dec 2026 | The final design is shown to the owner before anything is built in the new look | Asked for by the owner |
| 24 Dec 2026 | For 1.10.0 ten agents try the app as new users of different ages and needs. What they find (bugs, UI and UX) is fixed without asking first, then the version is made final | Asked for by the owner. For later versions the old rule stays: report first |
| 24 Dec 2026 | The new design is a mix: one strong idea per screen, not all at once. The line belongs mainly to running | Picked by the owner. Everything at once would be clutter |
| 24 Dec 2026 | Lifestyle, cycle, written notes and own words never go to the watch. A test stops new kinds of data until somebody decides | A screen on the wrist is seen by others |
| 24 Dec 2026 | Help numbers are for India, open the dialler and never call by themselves. Only numbers an official page confirms | A wrong number would be worse than none |
| 24 Dec 2026 | At most one line per exercise: a missing part comes before "ahead of last time" | The sets must stay visible |
| 24 Dec 2026 | On tired or painful days nothing compares you with last time | No pressure when the body needs rest |
| 24 Dec 2026 | The scale from 1 to 5 goes from red to green, with a different face and a word on each step | Everyone understands it, and it works without colour |
| 24 Dec 2026 | Lifestyle compares sleep and mood only after 8 days on each side. Masturbation is only noted | Fewer days are chance, and there is nothing to judge |
| 24 Dec 2026 | Cycle, lifestyle and their notes never appear in shared pictures, reports, the plan text for an AI, Health Connect or notifications | They are the most private things in the app |
| 24 Dec 2026 | The period log may show an estimated ovulation, always called an estimate and never offered as birth control | Picked by the owner. Before, idea I8 left it out |
| 24 Dec 2026 | The lifestyle block is off until switched on, only from 18 years, each part on its own | Nobody should be asked about this without wanting it |
| 24 Dec 2026 | The recovery chart shows an estimate until the person answers | The person knows better than a formula |
| 24 Dec 2026 | Unknown pack values are "?", totals with them "42+" | It fits the smallest phone and is honest |
| 24 Dec 2026 | Days with unknown values are left out of averages and advice | A missing number is not a bad day |
| 24 Dec 2026 | A striped barcode must read the same twice, and beats a QR code on the same pack | Packs often carry an advertising QR code |
| 24 Dec 2026 | Numbers a person corrected always win over the public list | They have the pack in their hand |
| 24 Dec 2026 | In a typed meal, an unsure match is marked "Is this right?" and an unknown word is shown as not found | A guess that looks certain would spoil the diary |
| 24 Dec 2026 | In a typed meal, a number from 20 up without a unit means grams | Nobody eats 200 pieces of paneer |
| 24 Dec 2026 | The barcode scanner uses only free, open parts, works on phones without Google services, and sends nothing but the barcode to Open Food Facts | The app stays free, open and private |
| 24 Dec 2026 | A typed meal always shows the list first, nothing is logged before a tap | A wrong match must be easy to correct |
| 24 Dec 2026 | Auto-pause is on for runs and rides, off for walks and hikes, with a switch for each | Weak GPS can mistake a slow walk for standing still |
| 24 Dec 2026 | Body weight switched off in Food disappears from Food and reports only. Hidden by My plan for a health reason, it disappears everywhere | Tidying one page should not remove data from another |
| 24 Dec 2026 | A calorie goal needs sex, age, height and weight | Otherwise it would rest on invented values |
| 24 Dec 2026 | After a pain note, own progression rules wait too | Safety before a plan |
| 24 Dec 2026 | Text size follows the phone up to 1.6 times | Older people could not read the app |
| 24 Dec 2026 | All 32 findings are fixed before 1.8.0 is published | Picked by the owner |
| 23 Dec 2026 | Only one hint at a time in a workout: first the weight, then the missing part | Two cards at once are too much between sets |
| 23 Dec 2026 | A part trained in the last 7 days is not called missing. Three times "Not now" means two quiet weeks | Helpful, not nagging |
| 23 Dec 2026 | Automatic backups are on from the start, with a switch to turn them off | People who lose data never set anything up before |
| 23 Dec 2026 | Android's copy goes to the person's own Google account only when it can be locked with their screen lock, and holds one small file without photos, sign-ins or keys | Safe by default |
| 23 Dec 2026 | Restoring checks the file, asks, and saves the current data first | A restore must never make things worse |
| 23 Dec 2026 | After 3 x 12 at 12.5 kg the hint says 15 kg for about 5 reps, not 1 | 12 reps at 12.5 kg is about as hard as 5 reps at 15 kg |
| 23 Dec 2026 | A person who switched on a progression rule keeps that rule. The hint speaks only on tired days | Two different targets would confuse |
| 23 Dec 2026 | The hint never adds weight after a sick day, an injury, a pain note, or with a heart condition or pregnancy | Safety first |
| 23 Dec 2026 | Lighter parts belong to one set and count as one set | That is how people count them |
| 23 Dec 2026 | Only one report at a time, and none when there is too little data | A window without news is only noise |
| 23 Dec 2026 | Shared report pictures leave out body weight and sleep | They are private, and sharing is quick |
| 23 Dec 2026 | Each tour also runs once for people who already use the app, with "Skip all tours" | Otherwise nobody with the app would ever see them |
| 23 Dec 2026 | After 1.8.0: one-line meals, auto-pause and a built-in barcode scanner | Picked by the owner from the list of ideas |
| 23 Dec 2026 | Three quiet layers of backup: a file in `Documents/StrideLift`, Android's own backup, and "Keep app data" when uninstalling | A person lost everything by reinstalling. None of the three needs any setup |
| 23 Dec 2026 | The app always asks before it restores something | Bringing back the wrong data is as bad as losing it |
| 23 Dec 2026 | Weight and exercise hints are suggestions. Nothing changes without a tap | The person knows their body better than the app |
| 23 Dec 2026 | Missing data counts as unknown, not as bad | Many people log only their workouts |
| 23 Dec 2026 | English only until features and stability are finished | One language is faster to build and to check |
| 23 Dec 2026 | Findings are reported first, the owner picks | The owner decides what belongs in the app |
| 23 Dec 2026 | No website and no Windows version | StrideLift stays an Android app |
| 23 Dec 2026 | Before publishing, a tester uses the app as a new person | The first such test found 23 bugs that automated checks had missed |
| 23 Dec 2026 | Ideas from AGPL projects are used, their code is not | Licence rules. See [RESEARCH.md](RESEARCH.md) |
| 22 Dec 2026 | Updates come from GitHub releases, inside the app | Free, no server, no Play Store account needed |
| 22 Dec 2026 | Built on GymMane, GPL-3.0, with "Based on GymMane by InlitX" shown | A strong base, and its licence asks for this |
| 22 Dec 2026 | Data stays on the phone. No account, no ads, no server | Free for everyone, and private |

## Open issues

Found, but not decided or not solved yet.

Points that need work are also [Issues](https://github.com/Dhyanam-Joshiara/StrideLift/issues), linked here with their number. New ones are only written there. This table keeps the limits and the history.

| # | Kind | What | Since |
|---|---|---|---|
| O1 | Check | GPS runs, reminders, the rest alarm, the camera and Health Connect were never tested on a real phone by us. We only have automated tests and a browser ([#3](https://github.com/Dhyanam-Joshiara/StrideLift/issues/3)) | 1.0.0 |
| O2 | Check | The strength card on Progress was not seen by the tester | 1.7.0 |
| O5 | Check | Calorie values for kabaddi and kho kho are estimates from similar sports. The official table does not list them | 1.7.0 |
| O6 | Limit | Totals for running shoes start at 0. Earlier kilometres cannot be entered | 1.7.0 |
| O8 | Limit | Some spice values are estimates: mixes are calculated from typical recipes, and a few values come from product labels or a related spice. Sources are in `tools/indian_foods/spices_sources.tsv` | 1.8.0 |
| O12 | Check | Backups on a real phone: does Android bring the copy back after reinstalling from a file, does "Keep app data" show on Samsung, does the file picker open in the right folder, and Android 7 to 9 ([#2](https://github.com/Dhyanam-Joshiara/StrideLift/issues/2)) | 1.8.0 |
| O13 | Limit | Backup files have no password. Anyone who can open the phone's files can read them | 1.8.0 |
| O21 | Limit | On a very small phone with Extra large text, the rest timer and a pain card together leave only the top of the first set in view | 1.8.0 |
| O22 | Change | After skipping the start, the activity level in Edit profile is already set to Moderate, and the weight ruler starts at 75 ([#17](https://github.com/Dhyanam-Joshiara/StrideLift/issues/17)) | 1.8.0 |
| O23 | Decision | A run on Wednesday counts for Thursday's planned run when it is at least 80 percent as long. The plan says "Done on Wednesday" | 1.8.0 |
| O45 | Decision | Goal dates stay on the phone, recovery answers go to the watch, because its weight hints need them | 1.10.0 |
| O47 | Check | The pages of World Triathlon and the Hyrox rule books could not be opened. The triathlon distances come from search results | 1.10.0 |
| O48 | Check | On a real phone: 1.10.0 was only tried in a browser and in tests. Camera, GPS, voice, notifications, dialler, watch and the screen reader need a real look ([#4](https://github.com/Dhyanam-Joshiara/StrideLift/issues/4)) | 1.10.0 |
| O55 | Check | On a real phone: the note the evening before a fasting day, sleep from Health Connect with naps ([#6](https://github.com/Dhyanam-Joshiara/StrideLift/issues/6)) | 1.11.0 |
| O56 | Limit | Weights of bars are usual values, not measured. People who typed the plates of one side only still get a number that is too low | 1.11.0 |
| O57 | Limit | Values of the 49 new foods come from typical home recipes. Sources for singhara and samak are thin | 1.11.0 |
| O58 | Limit | Ekadashi: 1 of 396 dates between 2025 and 2040 differs from a second program (November 2028, almost exactly at sunrise). Calendars of families can differ by a day, so dates can be moved | 1.11.0 |
| O64 | Check | The new drawings were compared with the written steps by us, not by a trainer. Tell us the name if one looks wrong | 1.12.0 |
| O65 | Check | On a real phone: the street map, sleep from Samsung Health, the warm-up and cool-down with sound and with the screen off ([#3](https://github.com/Dhyanam-Joshiara/StrideLift/issues/3)) | 1.12.0 |
| O66 | Decision | A run's start and end can be seen on the map inside the app. Shared pictures never show the map. Hide the first and last 200 m as an option? ([#23](https://github.com/Dhyanam-Joshiara/StrideLift/issues/23)) | 1.12.0 |
| O68 | Limit | The CSV export does not name the machine of a set | 1.12.0 |
| O59 | Limit | The steps of the renamed exercises are new in English only. The hidden languages keep the old ones | 1.11.0 |
| O60 | Limit | The watch always types the whole weight, bar included | 1.11.0 |
| O61 | Limit | Saving foods as one meal can change the total by 1 kcal: every total is the sum of the rounded lines, and a meal is one line | 1.11.0 |
| O50 | Change | After a wrong tap on "Pregnancy" the goal weight must be set again ([#11](https://github.com/Dhyanam-Joshiara/StrideLift/issues/11)) | 1.10.0 |
| O51 | Change | The first tip covers much of a very small screen ([#14](https://github.com/Dhyanam-Joshiara/StrideLift/issues/14)) | 1.10.0 |
| O54 | Not checked | Not repeated in the second check: a few low ones from Kabir, Dev and Priya. See the testers' notes | 1.10.0 |
| O52 | Change | The page of an exercise and the Food page on a wide window keep the older look ([#20](https://github.com/Dhyanam-Joshiara/StrideLift/issues/20)) | 1.10.0 |
| O41 | Limit | The studies behind soreness, training by cycle phase and goal dates were read as summaries only. The guides say so | 1.10.0 |
| O42 | Limit | Goal dates: with simulated people about 1 range in 4 was wrong. The app says "an estimate, not a promise" | 1.10.0 |
| O43 | Check | On a real phone: opening the dialler with a help number, the reminders for recovery and period, the voice against the last run ([#4](https://github.com/Dhyanam-Joshiara/StrideLift/issues/4)) | 1.10.0 |
| O44 | Change | "Normal" is cut off in the recovery settings with the largest text. Choosing only "Lower back" gives a workout with one exercise ([#13](https://github.com/Dhyanam-Joshiara/StrideLift/issues/13)), ([#15](https://github.com/Dhyanam-Joshiara/StrideLift/issues/15)) | 1.10.0 |
| O35 | Limit | Older app versions show 0 for values that 1.9.0 marks as not known | 1.9.0 |
| O28 | Check | The scanner with a real camera (light, torch, turned phone, refused permission) and one real lookup at Open Food Facts, which could not be reached while building ([#5](https://github.com/Dhyanam-Joshiara/StrideLift/issues/5)) | 1.9.0 |
| O29 | Decision | Open Food Facts likes apps to give a contact email and fill in a short form about their use. Today the app sends only its name, version and public web address | 1.9.0 |
| O30 | Limit | Android now asks for the camera permission before the first food, run or progress photo too, because the app has a camera screen of its own | 1.9.0 |
| O31 | Change | The gym pass scanner still works from a photo only ([#18](https://github.com/Dhyanam-Joshiara/StrideLift/issues/18)) | 1.9.0 |
| O24 | Check | Auto-pause with real GPS, and its notification, buzz and voice with the screen off ([#3](https://github.com/Dhyanam-Joshiara/StrideLift/issues/3)) | 1.9.0 |
| O25 | Limit | Stops under 9 seconds are not noticed. Fastest times still include pauses, as before | 1.9.0 |
| O26 | Change | The run page cuts the pace labels at 320 px, and the profile page is 2.5 px too wide with the largest text ([#13](https://github.com/Dhyanam-Joshiara/StrideLift/issues/13)) | 1.9.0 |
| O27 | Change | Weak GPS counts too many metres for slow walkers: about 70 m on 500 m in a simulation ([#7](https://github.com/Dhyanam-Joshiara/StrideLift/issues/7)) | 1.9.0 |
| O16 | Limit | Values for pickles, namkeen, bhujia, rusk, tinda, parwal, methi and amla were read from summaries, not from the official tables | 1.8.0 |
| O17 | Change | My plan's own questions still show calories when a person hid them without a health reason ([#10](https://github.com/Dhyanam-Joshiara/StrideLift/issues/10)) | 1.8.0 |
| O18 | Change | The watch adds ready-made plans without the question about barbells. The watch was never tested ([#19](https://github.com/Dhyanam-Joshiara/StrideLift/issues/19)) | 1.8.0 |
| O19 | Change | Long exercise and routine names still end in "..." in some narrow cards ([#13](https://github.com/Dhyanam-Joshiara/StrideLift/issues/13)) | 1.8.0 |
| O20 | Change | The small home-screen widget and the watch tile show 0 percent or a goal of 4 when no weekly goal is set ([#12](https://github.com/Dhyanam-Joshiara/StrideLift/issues/12)) | 1.8.0 |
| O11 | Limit | The studies behind the weight hints were read as summaries only. The full texts could not be opened | 1.8.0 |
| O9 | Limit | Nigella seeds (kalonji) and kasuri methi are missing, because no reliable values were found | 1.8.0 |
| O7 | Limit | Strava cannot be linked automatically without a server. The app exports a file instead ([details](RESEARCH.md#strava)) | 1.5.0 |
| O69 | Limit | On a very small phone with the largest text the set page shows no drawing and no three-part track, so that the set itself fits | 1.12.0 |
| O70 | Change | Words a beginner may not know in Settings, Training: RPE and RIR, deload week, rest-pause ([#16](https://github.com/Dhyanam-Joshiara/StrideLift/issues/16)) | 1.12.0 |
| O71 | Decision | The app grew by about 16 MB with the new drawings. The 3D medals (13 MB) and food pictures (11 MB) could be made smaller ([#24](https://github.com/Dhyanam-Joshiara/StrideLift/issues/24)) | 1.12.0 |
| O72 | Data | The butterfly stretch names the glutes as main muscle, it mostly stretches the inner thigh. A stretch can only have a whole muscle group so far, and the inner thigh is a part of the quads group ([#8](https://github.com/Dhyanam-Joshiara/StrideLift/issues/8)) | 1.13.0 |
| O73 | Change | A lunch of two saved meals says "2 foods" although the meals hold seven ([#9](https://github.com/Dhyanam-Joshiara/StrideLift/issues/9)) | 1.13.0 |
| O74 | Check | Tests written for daytime: in the first hour after midnight 13 tests that log a workout "now" fail (a workout counts for the day it started), and two import tests expect a time zone near UTC. The app is right. GitHub therefore tests with an evening clock between 23:00 and 01:00 UTC ([#21](https://github.com/Dhyanam-Joshiara/StrideLift/issues/21)) | 1.13.0 |
| O75 | Check | Friends has only run against a simulated Firebase. Before publishing: join on two real phones, add each other, chat, block, delete one account, and check that Google Drive backup still connects, because both use the same Google sign-in ([#1](https://github.com/Dhyanam-Joshiara/StrideLift/issues/1)) | 1.14.0 |
| O76 | Decision | A parent's consent for 16 and 17-year-olds in India (DPDP Act) before Friends is offered beyond the owner's circle | 1.14.0 |
| O77 | Decision | Notifications for new messages. They need a small server, for example a free Cloudflare Worker ([#22](https://github.com/Dhyanam-Joshiara/StrideLift/issues/22)) | 1.14.0 |

## Ideas waiting for a decision

Found in other open source apps in December 2026 and checked against our code. Three are picked for 1.9.0, the others wait.

| # | Idea | What people get | From | Work | Watch out |
|---|---|---|---|---|---|
| I1 | Step counter with the phone's own sensor | Daily steps on nearly any phone. Today steps need Health Connect | [Leafit](https://github.com/So1uv/Leafit), GPL-3.0 | Medium | A new permission and probably a permanent notification. Some phone brands stop it |
| I2 (picked for 1.9.0) | Type a meal in one line | "2 roti, 1 katori dal, curd" becomes a list to check and save | Idea from [FitBuddy](https://github.com/anantdark/FitBuddy), GPL-3.0 | Medium | Can match the wrong food, so it always shows the list first |
| I3 (picked for 1.9.0) | Auto-pause for walks and runs | The clock stops at a traffic light | [OpenTracks](https://github.com/OpenTracksApp/OpenTracks), Apache-2.0 | Small | Weak GPS can pause a slow walker. Needs a switch |
| I4 (picked for 1.9.0) | Barcode scanner inside the app | Packet food without typing. Today the scan button sends people to a separate GymMane app | [OpenNutriTracker](https://github.com/simonoppowa/OpenNutriTracker), GPL-3.0 | Medium | Needs internet for each new product. Indian products have gaps |
| I5 | App lock with PIN or fingerprint | Food, weight, mood and photos stay private on a shared phone | Idea from [drip](https://github.com/bloodyhealth/drip), GPL-3.0 | Small | A forgotten PIN |
| I6 | Share a meal or routine by QR code | A friend scans it and has your thali or plan | OpenNutriTracker, GPL-3.0 | Small | Big plans may not fit in one code |
| I7 | Daily habits on their own page | Tick "walk after dinner". One miss does not reset everything | Idea from [Loop Habit Tracker](https://github.com/iSoron/uhabits), GPL-3.0 | Small to medium | Own challenges can already count a habit, so it could feel double |
| I8 (picked for 1.10.0) | Period log | Periods and symptoms next to energy and training | Idea from drip | Medium | Very private. Optional, never shared, no fertility predictions |
| I9 | Calcium and B12 | Shows likely gaps, useful for vegetarians. Iron and potassium can be tracked today | Idea from OpenNutriTracker | Large | Reliable numbers for Indian dishes are hard to find |
| I10 | Bluetooth weighing scale | Step on the scale and the weight is logged | [openScale](https://github.com/oliexdev/openScale), GPL-3.0 | Large | Few people own one, and it cannot be tested without the scale |
| I11 (picked for 1.10.0) | Ready score | One number from 0 to 100 each morning from sleep, mood and recovery answers, with the reason and what to do today | Own idea, builds on today's advice card | Small | Must say "not enough yet" when data is missing |
| I12 (picked for 1.10.0) | What works for you | Own patterns: "After 7 hours of sleep you lift 6 percent more" | Own idea | Medium | Needs weeks of data, and is never a proof |
| I13 (picked for 1.10.0) | Goal date | "At this pace you bench 60 kg in about 5 weeks", also for 5 km and body weight | Own idea | Medium | A range, never a promise. Hidden for people with hidden numbers |
| I14 (picked for 1.10.0) | Beat your last time | Your last workout or run goes along live: 2 reps ahead, 40 m behind | Own idea | Medium | Off on tired or painful days |
| I15 (picked for 1.10.0) | Three small missions a week | Made from what is missing: "Train the upper chest", "Sleep 7 hours twice" | Own idea, builds on challenges | Medium | Always reachable, no loss when missed |
| I16 (picked for 1.10.0) | Levels for showing up | Points for coming back, not for lifting heavy, so beginners can win too | Own idea, next to the medals | Medium | Could feel like too much with medals and streaks |
| I17 (picked for 1.10.0) | Evening minute | One page closes the day: mood, water, missing meal, plan for tomorrow | Own idea | Small | One quiet reminder at most |

Looked at and left out: apps with an AGPL licence for code ([LiftLog](https://github.com/LiamMorrow/LiftLog), [wger](https://github.com/wger-project/flutter)), sleep recording with the microphone, and AI photo logging that needs a paid key.

## Progress so far

| Version | In one line |
|---|---|
| 1.16.0 | Breathing, guided yoga, twelve poses, faster pages |
| 1.15.2 | Chat with the keyboard open, share pictures to the feed, other machines, guides, Lifestyle in the score |
| 1.15.1 | The real 1.15.0, several quick picks, cardio in sight, filter by part of a muscle |
| 1.15.0 | The week as a race with friends, a feed, backup to the same Google account. The download held 1.14.1 by mistake |
| 1.14.0 | Friends, groups, leaderboards and chat |
| 1.8.0 | Backups that survive removing the app, weight hints, missing muscle parts, progress reports, tours, 74 more foods, 32 findings fixed |
| 1.7.0 | Easier for beginners, running plans, challenges, forgiving streaks, Indian sports, faster food logging |
| 1.6.1 | The update window comes to the user by itself |
| 1.6.0 | My plan, medals, tour, reminders, photos during runs, sharing. Friends written but off |
| 1.5.0 | Log any day, simpler Home, warm-up and cool-down, flexible workouts |
| 1.4.0 | 25 fixes after a review of the whole app |
| 1.3.0 and older | GPS runs, sleep, mood, own design, 112 Indian foods, updates inside the app |

Details are in the [changelog](CHANGELOG.md).

## How we work

1. The owner writes down wishes, or picks from the lists above.
2. The design is written here, together with the reason.
3. It is built in small parts, each with its own automated tests.
4. All tests run, and every main page is checked at three screen sizes.
5. A tester uses the app like a new person and writes down everything. The owner decides what is fixed.
6. Each version is one pull request. The owner merges it once the checks are green.
7. The version is published by the owner. GitHub builds and signs it ([RELEASING.md](RELEASING.md)).
