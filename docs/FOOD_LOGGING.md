# How to log food

One button, one list, one tap to log.

1. Open **Food** and tap the yellow button, for example **Add to lunch**.
2. Pick what you ate. Everything you pick lands in one list: **On your plate**.
3. Tap **Log lunch**. Nothing is logged before that tap.

## Ways to fill the plate

| You want | Do this |
|---|---|
| A meal you saved | Tap it under "Saved meals" |
| Something you often eat | Tap it under "Often" |
| Any other food | Type its name and tap it |
| A whole meal at once | Type or say `2 roti, 1 dal, curd` ([how it reads that](ONE_LINE_MEALS.md)) |
| A packet | Tap the barcode button ([more](BARCODES.md)) |
| Your usual lunch, a bit different | "Change it first" on the Food page |
| Only calories, a new food, a new dish, a photo, a meal from another day, all foods by kind | "Not in the list?" |

A food comes with the amount you logged most often. If it is new, with one normal portion.

## Change a line

- **Minus and plus**: pieces go one by one, below one by halves. Katoris, cups and glasses go by halves. Grams go in bigger steps when the amount is bigger.
- **Tap the amount** to type it, to switch between pieces and grams, or between raw and cooked.
- **Tap the name** for more about the food. With a small arrow there, you see other foods that fit your words.
- **The cross** removes it. "Undo" brings it back.

The total is always on the button.

## Saved meals: change them freely

A saved meal comes with all its foods as lines. The control next to its name is for the whole meal: half, 1, 1.5, 2 and so on. Below it you can change each food, remove one, or add others from the search.

**The saved meal itself never changes by accident.** When the plate is different, one small choice appears above the button:

| Choice | What happens |
|---|---|
| Just today (already chosen) | Only today's log is different |
| Update the saved meal | It comes like this next time. Foods you added beside it join the meal |
| Save as a new meal | You keep both |

Half or double is still the same meal, so there is no question.

**One more food in the meal?** Tap "Add a food" under the foods of the saved meal. The search opens and says "What you pick goes into Dal rice". Typing, scanning and a new food work as usual. The cross beside a food takes it out. The same works when you change a meal you already logged.

**The same as another day?** The three dots of a meal, "Repeat from". The foods come to your plate first, so you can add or remove something before you log them.

"Save this as a meal" keeps any plate for next time. To change a saved meal on purpose: Food, "Saved meals", the three dots, then tap an ingredient, "Add ingredient" or "Edit the saved meal".

## Closed the window too early?

The plate is kept, even when the app closes. The yellow button says "Go on with lunch". It waits until two days after that meal's day. A kept plate stays on this phone and is not part of backups, because it is not logged.

## Change what you logged

Tap **Change** above the foods of a meal. The same list opens. Also a meal logged as one dish shows all its foods. If you go back with changes, the app asks before it drops them.

## How it is stored

- A saved meal is one row in the log, with its name, how much of it you had, and a copy of its foods as you ate them. So calories, protein, minerals, water, reports, exports and Health Connect use the real foods of that day.
- It keeps the link to the saved meal. That is why "Your usual lunch?" still knows it after a small change, and offers it the way you changed it once you have eaten it like that twice.
- Changing or deleting a saved meal later does not change old days.
- The format is the same as before. Old days, backups and older app versions keep working.

## Limits

- The app does not know if you left something on the plate.
- Several changed saved meals at once: each one has its own choice, in the list.
- With calories switched off, the window shows no calories. They are still saved.

For developers: the list is `lib/models/meal_plate.dart`, saving and undo `lib/state/meal_plate_state.dart`, the window `lib/screens/nutrition/plate_sheet.dart`, the tests `test/food_logging_test.dart`.
