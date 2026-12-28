# tools/indian_foods: Indian foods

Adds rotis, rice, dals, sabzis, paneer, chicken, South Indian food, snacks, drinks and sweets to the food list.

| File | What it does |
|---|---|
| `recipes.py` | The recipes. **Edit this one** |
| `build.py` | Works out the values and writes them to `assets/data/foods.tsv` |
| `spices.py` | Spices, masalas, vegetables, pickles and other basics, with their portions and search words |
| `fasting.py` | Writes `lib/catalog/fasting_foods.dart` from the food list and the recipes. Run it last |
| `spices_sources.tsv` | Where each of those values comes from, and which ones are weak |
| `draw.mjs` | Draws a picture per dish into `assets/food/` |

```
python3 tools/indian_foods/build.py
python3 tools/indian_foods/spices.py
python3 tools/indian_foods/fasting.py
node tools/indian_foods/draw.mjs      # needs Playwright and Pillow
```

## How the numbers are made

Each dish is a home recipe. Its ingredients come from the food list the app already has, or from USDA data for the few it lacks (bajra, jowar, urad dal, soya chunks, sago).

1. Add up the ingredients.
2. Divide by what the cooked dish weighs. Rice drinks water, a fried puri loses it.
3. Work out calories: 4 per gram of protein and digestible carbohydrate, 2 for fibre, 9 for fat.

For paneer, part of the milk leaves with the whey, so `WHEY` says how much stays.

**These are estimates.** Your home's oil and portions differ. The app marks them as approximate, and people can save their own version. A few dishes use the closest ingredient we have, for example rice in place of flattened rice in poha.

## Everyday and fasting foods

Sandwiches, soups, shakes, sweets and vrat food follow the same method. Where USDA SR28 was read for them (cornflakes, buckwheat and amaranth flour, boiled sweet potato, potato chips), it was read from a copy of the SR25 release files, which give the same entries. Makhana uses figures quoted from Gopalan et al. 1987 in PMC3551101, water chestnut (singhara) flour PMC5223262, barnyard millet (samak) PMC10497464. Fibre or sugar that the source does not give is left empty. Recipes are typical home recipes, not measured ones. The table has no iron or potassium columns.

Fasting customs differ between families. `fasting.py` lists what is usual on a fruit or vrat day and what is usually left out; samak, kuttu, paneer, tomato, tea and coffee are marked usual for many, and a food in neither list is simply not known. These lists describe habits, they are not a rule or diet advice.

## Adding a dish

Add a line to `recipes.py`:

```
name | hindi | portion kind | portion grams | cooked grams | drawing | ingredients
```

```
jeera-rice | Jeera Rice | जीरा राइस | bowl | 150 | 285 | rice:fbf3dc:5b3a1c | rice:100 ghee:10 salt:1.5
```

The first column is the id and cannot change later. Use `=paneer:100` to use another dish as an ingredient. `bowl` is shown as "katori". Drawings are `flat`, `naan`, `puff`, `rice`, `bowl`, `dosa`, `idli`, `samosa` and others in `draw.mjs`, followed by colours.

## Credit

The recipe method, and the starting point for about 25 dishes, come from [health-app](https://github.com/shivamjaiswal011/health-app) by Shivam Jaiswal, under the MIT licence. The full notice is in [`CREDITS.md`](../../CREDITS.md). The drawings are ours.

India's official tables (IFCT 2017) are not used, because the open copies we found are under a licence that would restrict the app.
