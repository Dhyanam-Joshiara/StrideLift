# assets: pictures, sounds and data

Files shipped inside the app. A folder must be listed in `pubspec.yaml` to be included.

| Folder | Content | Source and licence |
|---|---|---|
| `lines/` | 525 exercise drawings, each with a man and a woman, 25 to 72 pictures per movement | Made for StrideLift with `tools/figure`, body model from MakeHuman (CC0) |
| `data/` | `foods.tsv` (foods) and `dishes.tsv` (ready meals) | GymMane, plus our Indian foods |
| `food/` | A 320 px picture per food, named after its id | GymMane, plus the Indian foods, drawn by `tools/indian_foods` |
| `icon/` | The app icon and its colour variants | StrideLift |
| `img/` | Logo, default avatar and banner, drinks, recovery pictures | StrideLift logo and avatar, the rest GymMane |
| `fonts/` | Stride Sans and Stride Display (from Archivo), Nunito for other scripts, and fonts for share cards | SIL Open Font License, see the `*-OFL.txt` files |
| `badges/`, `badges3d/` | Pictures for the older medals, flat and in layers for spinning. Newer medals are painted in code | GymMane |
| `audio/` | Rest alarm, and a silent file that keeps audio ready | GymMane |
| `seasonal/` | Fairy lights | GymMane |
| `shaders/` | Medal shine, colour picking and soft edges | GymMane |

## foods.tsv

One food per line, values per 100 g, tab separated. Drinks use 100 ml.

| Column | Meaning |
|---|---|
| `id` | `a:` plus a short name. The picture is `food/<short name>.webp` |
| `en`, `es`, `hi`, ... | Name in each language |
| `k` `p` `c` `f` | Calories, protein, carbohydrate, fat |
| `fi` `su` `na` | Fibre, sugar, sodium in mg |
| `an` | How much of the protein is from animals |
| `sa` `mu` `po` `aa` | Fat types and amino acids |
| `ml` | 1 for drinks |
| `kind`, `g` | Usual portion (`unit`, `bowl`, `glass`, ...) and its grams |
| `cat` | Category |
| `ax` | 1 when the values are an estimate |
| `cy` | Weight after cooking, for foods listed raw |
| `also` | Other words people search for |

**Never change an id.** Saved meals point to it. Do not edit rows with `cat` = `indian` by hand; change `tools/indian_foods/recipes.py` and run the build.

Keep notes like this one out of the subfolders: every file in them is packed into the app.

## Adding a file

Put it in the folder above that fits, keep it small, note its source and licence in [`CREDITS.md`](../CREDITS.md), and if you make a new folder, list it in `pubspec.yaml`.
