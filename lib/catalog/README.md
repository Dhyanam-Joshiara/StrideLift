# lib/catalog: built-in content

Everything that ships with the app and never changes while it runs: exercises, drawings of the body, medals and ready-made programmes.

## Exercises

| File | What it does |
|---|---|
| `exercise_catalog.dart` | The 515 exercises: id, name, main and secondary muscles, equipment, level, steps and the drawing to use. Also the sports and their icons (`kSportIcons`). |
| `exercise_aliases.dart` | Other names people use for an exercise, so search and import find it. |
| `garmin_exercises.dart` | Garmin's numbers for exercises, used to read and write `.fit` files. |
| `opengym_ids.dart` | openGym's exercise ids, used only when importing an openGym export. |
| `merged_exercises.dart` | Re-exports the list of duplicate exercises that were joined into one. |

## Programmes

| File | What it does |
|---|---|
| `program_templates.dart` | Ready-made routines: full body, push pull legs, Arnold, upper lower, StrongLifts, Starting Strength, home and calisthenics progressions. |

## Body drawings

| File | What it does |
|---|---|
| `body_svg.dart` | Outline of the male body, one path per muscle. |
| `body_svg_female.dart` | Outline of the female body. |
| `body_art.dart` | Picks which of the two to draw. |
| `detailed_muscles.dart` | Finer regions, such as upper chest or side delts. |

## Medals

| File | What it does |
|---|---|
| `awards.dart` | Names, texts and pictures of the achievements. |
| `medal_look.dart` | Metal and shape of each medal. |

## Good to know

- An exercise id is saved in people's history. **Never rename or reuse one.** To join two exercises, add the old id to the list in `packages/sync/lib/merged_exercises.dart`.
- Weekly splits (push pull legs, two muscles a day and so on) are in `lib/models/split.dart`. A split says *which muscles*, a programme says *which exercises*.
