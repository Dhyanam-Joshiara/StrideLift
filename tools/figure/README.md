# New exercise drawings

Draws the outlines of a real 3D body, man or woman, for any moment of an exercise. Every moment comes from the same body, so the movement is smooth and the lines keep one width.

1. `body.py` loads the body, `rig.py` bends its joints, `figure.py` adds clothes, hair, muscle lines and the coloured muscles.
2. `moves.py`, `m_chest.py`, `m_upper.py` and `m_legs.py` hold the exercises. Each is a small class: hands, feet and hips at the start and at the end, the equipment, the camera and the muscles.
3. `draw.py` finds the outlines, `lines.py` turns them into smooth strokes, `make.py <exercise>:<male|female>` computes 25 moments.
4. `pack.py` writes `assets/lines/<drawing>.<m|f>.bin`. `lib/widgets/line_art.dart` reads and plays it, sharp at any size, about 35 KB each.

Body model: base mesh, body shapes and skeleton of [MakeHuman](https://github.com/makehumancommunity/makehuman) (`makehuman/data`), released under CC0. It is not in this repository. Set the folder in `body.py`. Needs Python with numpy, scipy, opencv, scikit-image and embreex.

`old_raster.js`, `oldmeasure.py` and `oldfix.py` repair the older drawings in `assets/art/`: one line width in all pictures, and feet that stay in place and size. They need Playwright and potrace.
