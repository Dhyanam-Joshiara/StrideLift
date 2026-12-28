# My plan: how the numbers are made

The plan asks a few questions, then suggests daily calories, protein, carbs, fat, fiber and water. Every number is an estimate, not medical advice. The code is in `lib/models/energy_plan.dart` (pure logic), `lib/state/energy_plan_state.dart` (what gets saved and applied) and `lib/screens/energy_plan_screen.dart` with `energy_plan_steps.dart`.

## Energy your body uses

1. **At rest.** Mifflin-St Jeor: `10 x kg + 6.25 x cm - 5 x age`, plus 5 for men, minus 161 for women. When body fat is known (3 to 60 percent), Katch-McArdle: `370 + 21.6 x lean kg`.
2. **Your days, without training.** Rest is multiplied by a movement factor.

| Answer | Factor |
|---|---|
| Mostly sitting | 1.30 |
| Some walking | 1.45 |
| On my feet | 1.60 |
| Hard physical work | 1.80 |

These four steps are the app's own choice. They sit inside the ranges the Institute of Medicine uses for physical activity levels (sedentary 1.0 to 1.39, low active 1.4 to 1.59, active 1.6 to 1.89).

3. **Training.** `sessions a week x energy per session / 7`. With four or more sessions in the last 28 days, both come from the log. Otherwise a session counts as 50 minutes at 4 kcal per kg an hour above rest, the same value the Burned number uses for lifting.

**Training is never counted twice.** The usual activity factors (1.2 to 1.725) already include exercise. The plan asks about movement and training separately, adds training once, and spreads it over the week, so the target is the same every day. Using a plan therefore switches off "Add burned calories" and removes separate rest day goals. The result page says so first. If someone turns burned calories on later, the plan page points it out and offers to switch it off.

## The three options

| Goal | Gentle | Steady | Faster |
|---|---|---|---|
| Lose fat, body weight a week | 0.25 % | 0.5 % | 0.75 %, or 1 % from BMI 30 |
| Gain weight, or build muscle in the first 6 months | 0.2 % | 0.35 % | 0.5 % |
| Build muscle, 6 months to 3 years | 0.15 % | 0.25 % | 0.35 % |
| Build muscle, over 3 years | 0.1 % | 0.15 % | 0.25 % |
| Lose fat and build muscle | what you use | 5 % less | 10 % less |
| Stay healthy | what you use | | |

- One kg of body weight counts as 7,700 kcal.
- A cut is never more than 25 percent of what the body uses, or 1,000 kcal. An increase is never more than 20 percent, or 500 kcal.
- Steady is suggested. Gentle is suggested below BMI 23 when losing, and for building muscle with fewer than two sessions a week.
- An option that would come out almost the same as the one before it is left out, so sometimes there are fewer than three.

**Dates.** The app walks week by week. As weight changes, the body uses less or more (about 10 kcal per kg, times the movement factor, plus training). The first date assumes the plan is followed fully, the second assumes 70 percent. The change never drops below half of its first speed in this sum, because the plan is adjusted along the way. Longer than three years is shown as open.

## Protein, fat, carbs, fiber, water

- **Protein per kg:** lose 1.6, or 1.8 with two or more sessions; fat loss with muscle 2.0; muscle 1.8; gain 1.6; stay healthy 1.2, or 1.4 with three or more sessions. At most 35 percent of calories. By hand it can go up to 2.2 g per kg.
- **Which weight:** above BMI 25, the weight at BMI 25 plus a quarter of the rest.
- **Fat:** 0.8 g per kg of that weight, between 20 and 35 percent of calories.
- **Carbs:** what is left.
- **Fiber:** 14 g per 1,000 kcal, from 20 to 45 g.
- **Water:** 35 ml per kg of that weight, from 1.5 to 3.5 liters.

## Safety

| Situation | What happens |
|---|---|
| Under 18 | No cut and no plan numbers. Habits, and a word about a parent and a doctor |
| Pregnant or breastfeeding | No cut and no plan numbers. Habits, and the doctor or midwife |
| An eating disorder, now or in the past | No cut and no plan numbers. Habits, and an offer to hide calories and weight in the whole app. See [hidden numbers](#hidden-numbers) |
| BMI under 18.5 | Never a cut. Hold or gain |
| Prefer not to say, or no answer | Never a cut. Hold, or a gentle gain |
| Diabetes, kidney or heart disease, high blood pressure or regular medicines | Only the gentle option, and "talk with your doctor first" |
| Kidney disease | Protein at most 0.8 g per kg, no protein ideas |
| Kidney or heart disease | The water goal is not changed |
| High blood pressure or regular medicines | Water and protein are worked out as for everyone. The doctor is also asked about before a hard race programme |
| BMI under 20 | Only gentle loss |
| 65 or older | No fast option, and a note on muscle |

- **Targets below BMI 18.5 are refused.** The lowest one is shown.
- **Lowest calories:** 1,200 for women, 1,500 for men, and never under 90 percent of rest. The higher one counts. Changing numbers by hand on the plan page stays inside this.
- A habits plan also clears the weight goal and lifts a lower calorie goal to what the body uses.
- The "Calculate from my profile" button follows the same rules: no cut under 18, under BMI 18.5, or after a health answer that rules it out.

### The same limits at every door

One small file, `lib/models/food_rules.dart`, holds the limits. My plan, the goals sheet, typed numbers, rest day goals, the goal weight on Food and Progress, old backups and the text for an AI all ask it.

| Who | Lowest calorie goal | Goal weight | Fasting | Supplement ideas |
|---|---|---|---|---|
| Under 18 | What the body uses | None. Weight can still be logged | Not in the app | Not offered. What was added before stays |
| Pregnant, breastfeeding, or an eating disorder now or in the past | What the body uses | None | Asks for the doctor first, and rests after an eating disorder | As for adults |
| Adult with a BMI under 18.5 | What the body uses | From BMI 18.5 | Yes | As for adults |
| Other adults | 1,200 (women) or 1,500 (men), and never under 90 percent of rest | From BMI 18.5 | Yes | Only when the person trains for muscle |
| Age not known | 1,200 or 1,500 | From BMI 18.5. Without a height only upwards | The app asks for the birthday first | As for adults |

- Typing a lower number sets the lowest one and says why in one sentence. A goal weight that is too low is not saved, and the sheet names the lowest one.
- A saved goal that is too low, also from an old backup, is raised once, and Food says so in one sentence. For people whose limit is what the body uses there is room of 10 percent, for the others 5 percent, because the estimate moves a little with weight and training. The 1,200 and 1,500 are firm. Earlier days with such a goal are counted against the safe one, so eating very little is never shown as a target reached.
- When someone turns out to be under 18, a plan to lose weight becomes the habits plan, a goal weight goes, and a running fast ends quietly and is kept in the history.
- Under 18 the BMI tool shows the number but not the adult groups. The NHS says to use a different calculator for people aged 2 to 17, together with a parent or carer. The weekly minutes for sauna and cold, and the medals for them, are not shown either.
- Ramadan mode belongs to fasting, so it is for adults too.
- The limits for people under 18 are careful choices of this app. They are not a judgement about anyone's faith, sport or body.

**High blood pressure or regular medicines** is one answer on purpose: the app does not ask which medicine. The NHS says that people with a medical condition should talk to a GP or healthcare professional before they change their lifestyle, and names losing weight, eating well and moving as helpful for high blood pressure. So the plan stays gentle and points to the doctor, but does not forbid anything. The NHS pages give no other amount of water or protein for this group, so the app does not invent one. Some medicines do change how much a person should drink, which is why the note says to ask about them. This answer does not hold back weight hints or missions, as "Heart disease" does. An older version of the app that does not know this answer reads it as "Prefer not to say", which never suggests a cut.

**Where the answers live.** Health answers are kept in a separate note on the phone. They are not in backups, exports or server sync. They can be deleted on the plan page, and resetting the app removes them. A backup does hold the plan itself, including that it is a habits plan, but not why. After restoring on a new phone the app does not suggest eating less until the question is answered again.

### Hidden numbers

Calories are hidden when My plan hides them or when "Calories" is switched off in Food > Customize. Then no calorie number shows anywhere: food window, meals, dishes, search, Home, history, runs, reports, recap, shared texts, the CSV file and the home screen widget. The calorie calculator and the "ask an AI" helpers are not offered. Foods can be logged by name alone. The numbers are still saved, and Health Connect still gets them if you switched that on.

Weight is hidden in the same places when My plan hid it. Switching off "Body weight" in Customize only removes the card on Food and the weight in progress reports, so people who tidy up the Food page keep their weight on Home and Progress.

After "an eating disorder, now or in the past", hidden or not:

- No gram targets for protein, carbs and fat, no "left to eat", no medals for protein targets.
- A running fast ends (it is kept in the history) and no new one can start. The fasting card says why in one friendly sentence.
- No medals or monthly goals for weighing while weight is hidden.

With pregnancy or diabetes, the fasting card asks people to check with their doctor, and starting a fast needs a clear yes.

Changing the answer in My plan brings back exactly what the plan had hidden. If a backup is restored on a new phone, the private answer is not in it, so the app stays careful until My plan is answered again. The code asks one place: `showEnergy`, `showWeight`, `showFoodGoals` and `mayFast` in `lib/state/nutrition_state.dart`.

## Checking the plan

After 14 days, with at least four weigh-ins over ten days, the real change is compared with the expected one. The line through the weigh-ins of the last 28 days, or since the last change, gives the real pace.

- Under 100 kcal a day apart: no change.
- 100 to 199 apart: a suggestion of 100 kcal. 200 or more: 150 kcal.
- If at least seven days are logged and the average is more than 10 percent (and 150 kcal) off the target in the direction that explains the difference, the target stays. Days under half the target count as not fully logged.
- A suggestion to eat less never goes under the limits above.
- With a [fasting day](FASTING_DAYS.md) in that time the app never suggests less. Those days count with what was really logged.
- Nothing changes without a tap. After "Change it" or "Not now" the app waits another 14 days.
- When health answers or weight no longer allow a cut, the app offers the amount that keeps weight steady right away.

## Before the app knows you

Until a person gives sex, age, height and weight, or (from 18 on) types an own calorie number, there is no goal: the Food page, widgets, medals, recap, reports and "What we noticed" show only what was eaten. The water goal is then a general 2.5 L, not one worked out from a guessed weight. In My plan every question has its own page, and only "Next" moves on.

**Without My plan** the goal comes from the profile: what the body uses, 500 kcal less (at most 25 percent) with a lower goal weight, 300 more with a higher one. Protein follows the same table as My plan. The app takes the muscle row only when the person trains for it: the goal in My plan is muscle, or without a plan there were at least 8 lifting sessions in the last 28 days. Everyone else gets 1.2 g per kg, or 1.4 g with three or more sessions a week. The studies behind 1.6 to 1.8 g were done with people who lift weights to gain muscle (Morton and others), so that number is not a goal for someone who only wants to stay healthy, at 25 or at 63. The Calories and Protein tools use the same rule, so the number is the same in all three places. Creatine and other supplement ideas are shown only to adults who train for muscle.

Each protein idea stays under a sixth of the day's calories, so any three of them take at most half the day. Bigger usual portions are made smaller.

## Calories of sports

Calories are MET x body weight x hours. Values follow the Compendium of Physical Activities (Ainsworth and others, 2011) for normal, social play.

| Sport | MET | Taken from |
|---|---|---|
| Yoga | 2.5 | Hatha yoga |
| Surya Namaskar | 3.3 | Surya Namaskar |
| Pilates | 3.0 | Pilates, general |
| Cricket | 4.8 | Batting, bowling, fielding |
| Kho kho | 5.8 | No own entry. Running and tagging games played by adults |
| Kabaddi | 6.3 | No own entry. Touch rugby |
| Zumba and aerobics | 7.3 | Aerobic dance, general |
| Skipping rope | 8.8 | Slow pace, because most people pause between rounds |

Skipping counts as a sport when it is logged on its own. Inside a workout it stays a warm-up.

## What it cannot know

- Real needs differ between people with the same numbers, often by 10 percent or more.
- Weight jumps with salt, water, the menstrual cycle, travel and a new training plan. Two weeks can still mislead.
- Food logs are often too low. The app cannot see what was not logged.
- Which medicines you take, thyroid problems, menopause, allergies and other conditions are not asked about.
- BMI says little about very muscular people, and health risk can start at a lower BMI for many people of South Asian origin. The app uses 18.5 for everyone and gives no upper judgement.
- The formulas were made for adults. Very small, very tall and very old people are less well covered.
- Protein ideas follow the eating style, not allergies. Portions and values are guides.

## Sources

- Mifflin and others, 1990, American Journal of Clinical Nutrition: the resting energy formula.
- McArdle, Katch and Katch, Exercise Physiology: the lean mass formula.
- FAO/WHO/UNU, Human Energy Requirements, and Institute of Medicine, Dietary Reference Intakes for Energy, Carbohydrate, Fiber, Fat and Protein: activity levels, 14 g fiber per 1,000 kcal, ranges for protein and fat.
- Ainsworth and others, 2011, Compendium of Physical Activities: energy cost of training.
- Wishnofsky, 1958, American Journal of Clinical Nutrition: energy in a pound of body weight. Hall and others, 2011, The Lancet: why weight change slows down.
- Garthe and others, 2011, and Helms, Aragon and Fitschen, 2014: slower loss of about 0.5 to 1 percent a week protects muscle.
- Morton and others, 2018, British Journal of Sports Medicine, and the International Society of Sports Nutrition position stand on protein, 2017: 1.4 to 2.0 g per kg, little extra gain above about 1.6.
- KDIGO guideline for chronic kidney disease, 2024: 0.8 g protein per kg.
- NHS, [Lose weight](https://www.nhs.uk/better-health/lose-weight/) ("When to speak to a GP or healthcare professional"), [High blood pressure](https://www.nhs.uk/conditions/high-blood-pressure/) and [Physical activity guidelines for adults](https://www.nhs.uk/live-well/exercise/physical-activity-guidelines-for-adults-aged-19-to-64/), read on 25 December 2026: people with a medical condition should speak to a GP before they change how they eat or train.
- NHS, [Calculate your BMI](https://www.nhs.uk/health-assessment-tools/calculate-your-body-mass-index/), read on 25 December 2026: adults from 18, a separate calculator from 2 to 17 with a parent or carer.
- World Health Organization: BMI under 18.5 as underweight. WHO expert consultation, 2004, The Lancet: BMI in Asian populations.

The gain speeds, the older-adult rule, the 25 percent cap, the 90 percent of rest floor and the step sizes are careful choices of this app in line with common practice, not values copied from one study.
