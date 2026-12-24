# Type a meal in one line

Type what you ate in the food search, for example `2 roti, 1 katori dal, curd`. A row appears on top: "Add all: ...". Tap it, check the list, then tap "Log". Nothing is saved before that tap. Everything happens on the phone: no internet and no AI.

## When the row appears

- the text names two or more foods, or
- it names one food with an amount or a meal (`2 roti`, `200g paneer`, `poha for breakfast`).

A plain search such as `roti`, `dal chawal` or `roti with ghee` works as before.

## What it understands

| Part | Examples |
|---|---|
| Between foods | comma, "and", "aur", "with", "+", "&", "then", or just the next number (`2 roti 1 dal 1 curd`) |
| Numbers | `2`, `1.5`, `1/2`, `½`, `1 1/2`, `one and a half`, `half`, `a`, `ek`, `do`, `teen`, `aadha`, `dedh`, `dhai`, `a dozen`, `2x`, `x2` |
| Where the number is | before the food (`2 roti`) or after it (`roti 2`) |
| Weight and volume | g, gm, gram, kg, ml, l, litre |
| Kitchen units | piece, slice, cup, glass, bowl, katori, plate, spoon, chammach, tsp, tbsp, handful, mutthi, pinch, scoop, packet |
| Sizes | small (three quarters), medium, large or big (one and a half) |
| Meals | breakfast, lunch, dinner, snacks, nashta, subah, dopahar, raat, and your own meal names |
| Ignored words | "I had", "for", "some", "homemade", "maine", "khaya" and the like |
| Languages | English, Hindi words in English letters, and the common Hindi words in Devanagari |

Spoken text from the keyboard's microphone has no commas. It still works, because the names of the foods and the numbers show where one food ends.

## How it decides

**Where a food ends.** Commas and numbers come first. A longer stretch of words is kept together when it is the name of one food ("paneer butter masala", "chai without sugar"). Otherwise it is cut into known names ("poha chai banana"). If that would leave a word like "fried" or "shake" over, it is not cut ("chicken fried rice" stays one).

**"and" and "with".** "and" splits, unless the whole phrase is your own dish, or one half is not a food by itself. "with" keeps a name that exists as one food or dish ("roti with ghee"). If you wrote 2 or more in front of a ready plate, it is split, so `2 roti and sabzi` means two roti and one sabzi.

**"do" (two).** It counts only when it stands as a whole word where a number can stand. "do roti" is two roti. "dosa" and "dahi" are untouched, and "do pyaza" is read as a name.

**Which food a number belongs to.** If the line starts with a number, numbers belong to the food after them. If it ends with a number, to the food before them. A bare number between a piece food and a bowl food goes to the piece food (`chapati 3 sabzi` is three chapati).

**Which food is meant.** In this order:

1. the food you chose for the same words last time,
2. your own food or saved meal with that name,
3. a food or dish in the app with exactly that name (other spellings and plurals count),
4. the closest result of the normal food search, marked **"Is this right?"**.

If nothing fits, the row says **Not found** with "Search" and "New food". It is left out of the log, never guessed.

**Small words and other names.** A typed word must be a whole word of the food's name, its beginning (at most two letters short), a known spelling, or one typing mistake with the same first letter. A normal food word is never "corrected" into another one.

**Vegetables.** `bhindi`, `gobi`, `baingan`, `cabbage`, beans, `matar` mean the cooked dish (Bhindi Masala, Aloo Gobi and so on). Vegetables usually eaten raw (tomato, cucumber, onion, carrot, lettuce and the like, also broccoli and corn) stay plain, and so does anything you call raw, boiled, steamed or roasted. There is no dish yet for lauki, karela, methi, palak, tinda, turai, capsicum and others: next to roti, rice or paratha these say "Not found" instead of guessing the raw vegetable.

**Dry or cooked.** A weight of oats, rice, pasta, dal, poha or quinoa up to 80 g is read as dry, above that as cooked. It says "Is this right?" and the other one is the first choice under "Change". "raw", "dry" or "cooked" in the text settles it. A katori or bowl is always cooked.

**Amounts.**

- One packet of instant noodles is 70 g.
- A number with no unit counts natural portions (pieces, katoris, cups). From 20 upwards it is read as grams (`paneer 200`).
- A unit that is not the food's own is turned into grams: katori or bowl 150 g, cup 150 g, glass 250 g, plate 225 g, tbsp or spoon 15 g, tsp 5 g, handful 30 g, scoop 30 g, pinch 0.5 g.
- One plate is 3 idli, 4 puri, 6 pani puri or momos, 2 medu vada or samosa, 4 dhokla, or one and a half katori.
- Single nuts have a weight: almond 1.2 g, cashew 1.5 g, walnut 4 g, peanut 0.6 g, pistachio 0.7 g.
- No amount: the amount you logged most often for this food among the last 10 times. If you never logged it, one usual portion.
- Guessed amounts are marked "Is this right?" too.

## Learning

When you pick a different food for some words and then log, those words choose that food next time. The last 200 choices are kept, saved with your data and backups. Food settings (Customize) has "Forget my food choices".

## Limits

- It does not know foods that are not in the list or among your own. Whey and Marie biscuit values are typical ones, brands differ.
- `2-3 roti` is read as 3.
- "half fry" and "half boiled" are not read as half.
- Gluten, brand names and cooking oil you did not type are not added.
- The keyboard's key says Search, so it cannot type a new line. Pasted lines work.
- "sabzi", "salad", "chutney" or "halwa" alone pick a common one and ask you to check.
