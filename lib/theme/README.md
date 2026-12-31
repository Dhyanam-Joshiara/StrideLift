# lib/theme: colours and type

The design tokens. Screens ask for a role, such as "main button", never for a colour code.

## Files

| File | What it does |
|---|---|
| `app_colors.dart` | `GymColors` for dark, black and light. Also the brand colours `kTrack` (blue), `kBib` (yellow), `kInk` and `kLaneLine`. |
| `app_theme.dart` | Text styles: `AppTheme.f(size)` for most text, `d` for display, `s` for body text. |
| `ground_tone.dart` | The background colours of the big pages, such as a workout or the mood page. |
| `mood_scale.dart` | The five colours from bad to good. |

## Using it

```dart
final gc = context.gc;
Text('Hello', style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text));
```

| Token | Use |
|---|---|
| `bg`, `bgRaised`, `bgRaised2` | Page, card, control on a card |
| `text`, `textSecondary`, `textTertiary` | Main, supporting, hint |
| `ember`, `onEmber` | Main button and selected state, and the text on it |
| `accent` | Icons, links, first chart line |
| `sage`, `warn`, `danger`, `info` | Good, careful, destructive, neutral information |

Text of 24 px and more switches to the wide display font on its own. Scripts the main font lacks fall back to Nunito.

`test/training_form_test.dart` fails if a colour drops below readable contrast. The reasons behind the design are in [`docs/DESIGN.md`](../../docs/DESIGN.md).

## Adding a colour

Add the field to `GymColors` and give it a value in every theme (dark, black and light). Prefer an existing role first.

## Pitfalls

Use the blue track card once per screen. Do not write colour codes in screens.
