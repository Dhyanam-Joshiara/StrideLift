# lib/catalog: built-in content

Everything that ships with the app and never changes while it runs: exercises, body drawings, medals, programmes and tips. No user data lives here.

## Files

| File | What it does |
|---|---|
| `exercise_catalog.dart` | More than 520 exercises: id, name, main and secondary muscles, equipment, level, steps and drawing. Also the sports and their icons (`kSportIcons`) |
| `exercise_aliases.dart` | Other names people use for an exercise, so search and import find it |
| `garmin_exercises.dart` | Garmin's numbers for exercises, used to read and write `.fit` files |
| `opengym_ids.dart` | openGym's exercise ids, used only when importing an openGym export |
| `merged_exercises.dart` | Re-exports the list of duplicate exercises joined into one |
| `program_templates.dart` | Ready-made routines: full body, push pull legs, Arnold, upper lower, StrongLifts, Starting Strength, home and calisthenics |
| `body_svg.dart`, `body_svg_female.dart` | Outlines of the male and female body, one path per muscle |
| `body_art.dart` | Picks which of the two to draw |
| `detailed_muscles.dart` | Finer regions, such as upper chest or side delts |
| `body_areas_svg.dart` | The parts inside each muscle, for both bodies. **Written by [`tools/body`](../../tools/body/README.md)** |
| `movements.dart` | Which movement an exercise is, whether it uses more than one joint, and the numbers behind the strength levels |
| `fasting_foods.dart` | What is usual and not usual on a fasting day. **Written by [`tools/indian_foods`](../../tools/indian_foods/README.md)** |
| `awards.dart` | Medal categories, names, texts and which medals have picture files |
| `medal_look.dart` | Metal, shape and icon of each medal |
| `guides.dart` | The step by step guides for new users |
| `tips.dart` | The tips for new users, the tour steps and "What's new" |

Weekly splits are in `lib/models/split.dart`. A split says *which muscles*, a programme says *which exercises*.

## Adding an exercise

1. Add an `Exercise(...)` to `exercise_catalog.dart` with a new id that was never used.
2. Draw it with [`tools/figure`](../../tools/figure/README.md), a man and a woman. Point `art:` at the name of the drawing in `assets/lines/`.
3. Run `flutter test test/catalog_test.dart`. It checks that drawings exist and that none is left unused.

## Adding a guide

Add a `HowTo` to `howTos()` in `guides.dart`: an icon, a title, 3 to 5 steps and where "Show me" leads. The steps are one text in `app_en.arb`, one line each. Write the names of buttons in quotes: `test/guides_test.dart` checks that a button is really called that.

## Adding a medal

1. Add a value to `AwardId` in `lib/state/awards_state.dart`, and its goal and current value in `awardGoal` and `awardValue`.
2. Put it in one group of `kAwardGroups` in `awards.dart`.
3. Add its name, line and "what is missing" text (`awardName`, `awardLine`, and for counted medals the "more to go" case in `medalMissing`), with keys in `lib/l10n/app_en.arb`.
4. Give it an icon, metal and shape in `medal_look.dart`. No picture is needed: medals without one are painted by `lib/widgets/painted_medal.dart`.
5. Update the expected count in `test/medals_test.dart` and run it.

## Adding a tip

Add a `Tip` to `kTips` in `tips.dart` with `since:` set to the version that brings it, a kind (`tour`, `page` or `fresh` for What's new), a topic, an icon, a title and body from `app_en.arb`, and a `route` if it points to a screen. **Every release needs at least one tip** with its version, or the version listed in `kVersionsWithoutTips`. `test/tips_test.dart` enforces this and checks that every route exists.

## Pitfalls

- An exercise id is saved in people's history. **Never rename or reuse one.** To join two exercises, add the old id to `packages/sync/lib/merged_exercises.dart`.
- A medal's name in `AwardId` is saved too. Do not rename it.
