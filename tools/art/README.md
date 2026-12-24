# Exercise drawings with a woman

Draws the woman's version of an exercise and writes `assets/art/<name>.f.txt`. Do not edit those files by hand.

**Reads:** one Python file per exercise in this folder, and the original drawing in `assets/art/` for plates, bar and bench.

```
sudo apt install potrace libegl1
pip install skia-python fonttools pillow
python3 tools/art/generate.py
flutter test test/woman_art_test.dart
```

## How a drawing is described

The canvas is 512 x 512, in the coordinates of the first frame of the original. Each body part is a white `fill`, which hides what is behind it, and `ink` lines through hand placed points. A third value `'c'` makes a corner. `tick` is a short fold or muscle line, `orig` copies a piece of the original drawing. Parts are drawn from back to front, then traced into one path per frame.

Feet, legs, torso and head are described once and used in every frame when they do not move, so nothing trembles in the animation.

## Add one

1. Look at the original with a grid and copy one of the files here as a start. Keep camera, equipment and movement.
2. Add it to `generate.py` and its name to `kWomanArt` in `lib/widgets/exercise_art.dart`.
3. Look at it at 72, 200 and 800 px, light and dark, next to the original.
