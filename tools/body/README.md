# Body drawings

Draws the woman's figure and cuts both figures into muscle parts.

**Reads:** `woman.py` (outline, hair, muscles and part borders of the woman), `man.py` (part borders of the man) and `lib/catalog/body_svg.dart` (the man's drawing from GymMane).

**Writes:** `lib/catalog/body_svg_female.dart` and `lib/catalog/body_areas_svg.dart`. Do not edit these two by hand.

```
pip install shapely
python3 tools/body/generate.py
flutter test test/body_areas_test.dart test/body_symmetry_test.dart
```

`shapes.py` holds the geometry that both figures share. `draft.py` draws a quick picture while you change one.

## How a figure is described

Points are `(distance from the middle line, height)` for one half of the body. The other half is mirrored. A third value `'c'` makes a corner, all other points are joined by a smooth curve. The canvas is 535 x 462, the front stands at x 129.5, the back at 397.

- `FRONT`, `BACK`: muscles in drawing order. Each is cut to the outline and keeps a small gap to the ones before it, so points may lie outside the body.
- `MASKS_...`: borders inside one shape, for example upper, middle and lower chest.
- `WHOLE_...`: a point inside a shape that is one part as a whole.
- `TRAP_LINE`: border between the top and the middle of the back.
- `shin` has no part and is left out on purpose.

In the man's file three things were changed by hand once: the large back shape was cut at `TRAP_LINE`, the side of the hip moved to `glutes`, the small waist piece to `obliques`.
