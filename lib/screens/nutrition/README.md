# lib/screens/nutrition: food tracking

The parts of the food page. Every file is a `part of '../nutrition_screen.dart'`, so they share private widgets.

## Files

| File | What it does |
|---|---|
| `food.dart` | Searching, categories, food details, logging a food, making your own. |
| `meals.dart` | Meals of the day, favourites, saved meals, recipes. |
| `cards.dart` | The cards on the page: calories, macros, water, protein shakes, supplements, amino acids. |
| `plans.dart` | Meal plans for a week. |
| `prep.dart` | Cooking in batches and splitting into portions. |
| `fasting.dart` | Fasting timer. |
| `supp_progress.dart` | Supplement history. |
| `ai.dart` | The copy-and-paste chatbot helper for meals. |
| `settings.dart` | Goals, what to track, and the page about nutrition. |

## How it connects

`nutrition_screen.dart` holds the page; these parts draw it and call `lib/state/nutrition_state.dart`. The calorie goal can come from My plan (`lib/screens/energy_plan_screen.dart`).

## Where the foods come from

`assets/data/foods.tsv` holds more than 650 foods, with 112 Indian ones built by [`tools/indian_foods`](../../../tools/indian_foods/README.md). `assets/data/dishes.tsv` holds ready meals made from them, such as a veg thali.

A new food category needs a value in `FoodCat`, a place in `foodCatOrder`, and a name and picture in `food.dart`.

## Adding a food

Indian dishes: add a recipe in `tools/indian_foods/recipes.py` and run the build. Others: add a row to `foods.tsv` (columns in [`assets/README.md`](../../../assets/README.md)) and a picture in `assets/food/`.

## Pitfalls

Saved meals point to food ids, so never change one.
