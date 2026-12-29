# Exercise drawings

Draws the outlines of a real 3D body, man or woman, for any moment of an exercise. Every moment comes from the same body, so the movement is smooth and the lines keep one width. All 525 drawings of the app come from here.

## How a drawing is made

1. `body.py` loads the body, `rig.py` bends its joints, `figure.py` adds clothes, hair, muscle lines and the coloured muscles.
2. `m_*.py` and `g_*.py` hold the exercises. Each is a small class: hands, feet and hips from start to end, the equipment, the camera and the muscles. `props.py` and `kit_gc.py` hold bars, benches and other parts. [`GUIDE.md`](GUIDE.md) shows how to write one.
3. `make.py <drawing>:<male|female>:<module>` computes one repetition. `fit.py` moves the camera back until the whole body is in the picture, and chooses 25 to 72 pictures, more for big and fast movements.
4. `draw.py` finds the outlines, `lines.py` turns them into smooth strokes.
5. `pack.py` writes `assets/lines/<drawing>.<m|f>.bin`, `connect.py` updates the list in `lib/widgets/line_art.dart` and the exercise list. Set `GYM` to the folder of the app.

`lib/widgets/line_art.dart` reads and plays a drawing, sharp at any size, about 50 KB each.

## Checks

| Script | What it shows |
|---|---|
| `review.py`, `film.py` | Start, middle and end, or a whole movement, to compare with the written steps |
| `motion.py`, `strip.py` | The biggest step between two neighbouring pictures, and the pictures around it |
| `yellow.py`, `angle.py` | Whether the working muscle can be seen, and a better camera angle if not |

`test/line_art_test.dart` checks that every exercise has both drawings, that nothing jumps and that a muscle is visible.

Body model: base mesh, body shapes and skeleton of [MakeHuman](https://github.com/makehumancommunity/makehuman) (`makehuman/data`), released under CC0. It is not in this repository. Set the folder in `body.py`. Needs Python with numpy, scipy, opencv, scikit-image and embreex.
