# The Food page: the plate and the run day

The plate shows one meal: the meal for this time of day, or the one you tap below it. The rules are in `lib/models/usual_meal.dart` and `lib/models/run_fuel.dart`, saving in `lib/state/plate_state.dart`, the page in `lib/screens/nutrition/plate.dart`, the tests in `test/food_plate_test.dart`.

## What is on the plate

| The plate | Means |
|---|---|
| Food in full colour | You logged it. Tap a food to change or remove it |
| Pale food with a dashed circle | A suggestion. Nothing is logged yet |
| Empty | Nothing logged and no habit. Tap it: the same as the yellow button |
| Your photo | You saved a photo for this meal instead of foods |

A single dish with several foods, such as a thali, is laid out with its foods. Next to other foods it is a small plate of its own. If the dish has a photo of yours, that is used.

Up to six foods lie on the plate and two drinks stand beside it. The rest is behind "+3". Foods are added with the yellow button.

## Your usual meal

The app suggests a meal only when it is your own habit:

1. It looks at the same meal on the **7 days before** the day you see.
2. Two meals count as the same when at least **two thirds** of all their foods are the same. Roti, dal and curd is the same as roti and dal. Poha and tea is not the same as idli and tea.
3. The meal must be there on at least **2 of the 7 days**. The most frequent one wins, then the newest.
4. It shows the newest of these meals exactly as you logged it, with its amounts. It never mixes two meals.

"Yes, same again" logs it, with Undo. "Change it first" opens it as a list, so you can change amounts, remove or add before you log. "Not today" empties the plate for that meal and day. The line below says on how many days you had it.

If your meal plan has something for this meal, the plate shows that instead, and says so.

There is no suggestion for days to come, while a fast is running, when the meal has a photo or note, and after an eating disorder answer in My plan.

These numbers are our own choice, not from a study.

## A day with a run

When a run or race is planned today and not done yet, the top shows the order of the day in place of the plate: at most five stops. Tap a meal to see its plate, tap the shoe to come back. After the run the plate is back.

**Where the times come from**

| Stop | Time |
|---|---|
| Logged meal | When you logged it |
| Meal still open | The middle of its times on the last 14 days, with at least 3 days. Without that it is not shown |
| Run | The time you set for today, else the middle start of your runs in the last 8 weeks. It needs 3 runs, and more than half of them within 90 minutes of that time |
| Snack | 90 minutes before the run |

Without a time for the run the plate stays, and one card asks for it. A meal you did not log never stays the next stop for longer than an hour.

**The snack.** One source, opened and read on 24 December 2026: the NHS page [Couch to 5K running plan](https://www.nhs.uk/better-health/get-active/get-running-with-couch-to-5k/couch-to-5k-running-plan/), under "Fuel for your body": "Have a light but carbohydrate-based snack 1 to 2 hours before you run. A banana or slice of toast is a great option to give you an energy boost."

It is not shown when you ate or usually eat in the 2.5 hours before, when it would be before 7 in the morning, less than an hour before the run, during a fast, after the cross was tapped that day, or with any health answer in My plan (for example diabetes or kidney disease).

## Numbers

- A meal's calories are the sum of the rows as you see them, so 205, 98 and 93 make 396. The day adds up the same way.
- Calories switched off: no calories on the plate, the meals, the run day or the day bar. The bar says how many meals are logged.
- After an eating disorder answer: also no "left", no goals and no grams on the page.
- `?` and `42+` mean the same as [everywhere](BARCODES.md#when-the-pack-does-not-give-a-value).

## Where things are

| Thing | Place |
|---|---|
| Other days | "Today" on top opens the week. Swiping sideways on the green part also changes the day |
| Daily goals, My plan | Target button on top |
| Copy the day as text, Customize, What we noticed | Three dots on top |
| Add anything: type, search, scan, saved meals | The yellow button. See [FOOD_LOGGING.md](FOOD_LOGGING.md) |
| Only calories, photo and note, copy a meal from another day, new food, new dish, all foods by kind | The same window, "Not in the list?" |
| Change what you logged, line by line | "Change" above the foods of the meal |
| Save as meal, move, clear | The three dots next to it |
| Eaten, burned, goal | Tap the day bar |
| Favourites, saved meals, water, shake, supplements, fasting, prep, plans, shopping list, details | Below, in the old order. A running fast comes up to the day bar |

## Limits

- The app knows what you logged, not what you ate. A meal logged late has a late time.
- Two meals with different names for the same dish count as different.
- On a wide screen in the browser the page keeps its cards and has no plate.
