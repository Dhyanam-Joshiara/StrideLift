# New exercise drawings (trial for 1.12.0)

Draws the outlines of a real 3D body, man or woman, for any moment of an exercise. Every moment comes from the same body, so the movement is smooth and the lines keep one width.

- `body.py` loads the body, `rig.py` bends its joints, `draw.py` finds the outlines, `figure.py` adds clothes, hair, muscle lines and the coloured muscle, `moves.py` holds the exercises, `anim.py` makes the frames.
- Body model: base mesh, body shapes and skeleton of [MakeHuman](https://github.com/makehumancommunity/makehuman) (`makehuman/data`), released under CC0. It is not in this repository. Set the folder in `body.py`.
- Needs Python with numpy, scipy, opencv, embreex.

A new exercise is a small class in `moves.py`: where hands, feet and hips are at the start and at the end, the equipment, the camera and the muscles.
