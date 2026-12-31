# lib/l10n: languages

Every text the user reads. `app_en.arb` is the source; the other `app_*.arb` files are translations. **The app shows English only for now:** `kEnglishOnly` in [`lib/language_config.dart`](../language_config.dart). Nothing was deleted, 22 languages are kept: ar, bn, de, en, es, fa, fr, hi, id, it, ja, ko, nl, pl, pt, ru, tr, uk, ur, vi, zh and zh_Hant.

| File | What it is |
|---|---|
| `app_en.arb` | English, the source. Add new texts here |
| `app_hi.arb`, `app_es.arb`, ... | One file per language |
| `app_localizations*.dart` | **Generated.** Never edit by hand |
| `catalog_*.dart` | Exercise names and steps in some languages |
| `l10n.dart` | `t`, the current language, plus dates, numbers and muscle names |

## Adding a text

1. Add it to `app_en.arb`:
   ```json
   "pickTitle": "What are you training today?",
   ```
   With a value inside, describe it too:
   ```json
   "splitStartSport": "Start {sport}",
   "@splitStartSport": {"placeholders": {"sport": {"type": "String"}}},
   ```
2. Run `flutter gen-l10n`.
3. Use it: `Text(t.pickTitle)`.
4. If you did not translate it everywhere, add the key to `test/pending_translation_keys.txt`. Those languages show English until someone translates it.

Texts StrideLift added are mostly English only for now. Translations are welcome, see [`TRANSLATING.md`](../../TRANSLATING.md).

## Adding a language

1. Copy `app_en.arb` to `app_<code>.arb`, change `@@locale`, and translate `languageName` first.
2. Run `flutter gen-l10n`, then `flutter test test/i18n_test.dart`.

Full steps: [`TRANSLATING.md`](../../TRANSLATING.md).

## Pitfalls

- Do not commit edits to generated files by hand.
- Keep `{placeholders}` as they are in every language.
