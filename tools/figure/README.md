# Exercise drawings

Draws the outlines of a real 3D body, man or woman, for any moment of an exercise. Every moment comes from the same body, so the movement is smooth and the lines keep one width. All 537 drawings of the app come from here.

## How a drawing is made

1. `body.py` loads the body, `rig.py` bends its joints, `figure.py` adds clothes, hair, face and the fine muscle lines.
2. `m_*.py` and `g_*.py` hold the exercises. Each is a small class: hands, feet and hips from start to end, the equipment and the camera. `props.py` and `kit_gc.py` hold bars, benches and other parts. [`GUIDE.md`](GUIDE.md) shows how to write one.
3. `grasp.py` closes a hand round a handle: every finger bends until it touches, the thumb closes from the other side. `arms.py` finds the handle each hand holds, keeps the wrist in line with the forearm and turns the elbow where a real arm could not go further, or where it would pass through the body. The same for the whole movement, so nothing jumps.
4. `anat.py` holds the 24 muscle parts and the direction of their fibres. `shares.json` is written by the app itself, so yellow (works most) and blue (helps) are always the same as on the 2D body. `shares.py` reads it. `blue.py` works out only the blue layer again when helper muscles change.
5. `angle2.py` looks for a camera from which the yellow muscle can be seen, as near as possible to the first one, and only if the movement stays clear. `ang_fix.json` holds angles chosen by hand, `core.json` the exercises that show the side of the belly.
6. `full.py` draws one moment: outline, fine lines, yellow, blue, fibres. Hands come from a close-up of their own, three times sharper. `draw.py` finds the outlines, `lines.py` turns them into smooth strokes.
7. `make2.py <drawing>:<male|female>` computes one repetition. `fit.py` moves the camera back until the whole body is in the picture, and chooses 25 to 72 pictures, more for big and fast movements.
8. `pack.py` writes `assets/lines/<drawing>.<m|f>.bin`, `connect.py` updates the list in `lib/widgets/line_art.dart` and the exercise list. Set `GYM` to the folder of the app.

`lib/widgets/line_art.dart` reads and plays a drawing, sharp at any size.

## Checks

| Script | What it shows |
|---|---|
| `armall.py`, `allstat.py` | Wrist, forearm and elbow of every hand against what a real arm can do, and arms that pass through the body |
| `upper.py`, `hbef.py`, `hands.py` | Arms and hands close up, shaded, also before and after |
| `still2.py` | Two moments of every finished drawing |
| `review.py`, `show2.py` | Start, middle and end of chosen exercises on one picture |
| `cams.py`, `lev4.py`, `corelist.py` | From where the working muscle is seen best |
| `film.py`, `motion.py`, `jerk2.py`, `strip.py` | A whole movement, and the biggest step between two neighbouring pictures |

After changing a finished drawing, `refine.py` computes only the fine lines and colours again, and `arrows.py` the arrows. `armscan.py` lists what each hand holds, `groups.py` sorts the exercises into the `g_*.py` files, `tilt.py` leans the camera.

`test/line_art_test.dart` checks that every exercise has both drawings, that nothing jumps and that a muscle is visible.

Body model: base mesh, body shapes and skeleton of [MakeHuman](https://github.com/makehumancommunity/makehuman) (`makehuman/data`), released under CC0. It is not in this repository. Set the folder in `body.py`. Needs Python with numpy, scipy, opencv, scikit-image and embreex.
