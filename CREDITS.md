# Credits

## GymMane

StrideLift is based on GymMane by InlitX, https://github.com/InlitX/GymMane, under
GPL-3.0-only with the attribution term in [ADDITIONAL_TERMS.md](ADDITIONAL_TERMS.md).
The exercise and food libraries, body map, gym logging and most screens' behaviour come
from it. The StrideLift name, logo, colours, typography, track-lane artwork, GPS tracking,
guided intervals, training load, sleep and mood logs, daily coach and Drive backup do not.

## Ideas

Training load was inspired by [OpenAthlete](https://github.com/openathleteorg/openathlete),
guided intervals by [Leafit](https://github.com/So1uv/Leafit), and the overall scope by
[openGym](https://github.com/DuarteSantos8/openGym) and [Plate](https://github.com/acara-app/plate).
No code or artwork was copied from these four. [docs/RESEARCH.md](docs/RESEARCH.md) lists which
ideas came from which project, including "What we noticed" from
[health-app](https://github.com/shivamjaiswal011/health-app).

## Packed food and barcodes

Packed food data comes from [Open Food Facts](https://world.openfoodfacts.org), under the
[Open Database License (ODbL) 1.0](https://opendatacommons.org/licenses/odbl/1-0/); contents under the
Database Contents License. Barcodes are read with ZXing core and AndroidX CameraX, both under the
Apache License 2.0.

## Exercise illustrations

The exercise art in `assets/art/` comes from
[Workout Guide](https://github.com/bryllim/workout-guide) by
[Bryl Lim](https://bryllim.com), which builds on pose artwork from
[Everkinetic](https://github.com/everkinetic/data).

Both are licensed under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), and GymMane's
copy stays under that same license — the rest of the app is GPLv3.

**Changes made.** Each Workout Guide frame is a 512 × 512 SVG holding a single
`<path>`. That path data was lifted into one plain-text file per exercise —
three lines, one per frame — so the app draws it with `path_drawing` and tints
it with the current theme instead of shipping a fixed-colour image. The
geometry is untouched.

Every exercise in the catalogue names the illustration it uses in its `art:`
field, and the files under `assets/art/` are named after the Workout Guide
exercise they come from, so any frame can be traced back to its original.
Exercises share an illustration only when the movement and the equipment are the same.

**Taken straight from Everkinetic.** 88 illustrations that Workout Guide does
not use come directly from the Everkinetic `dist/svg/` drawings: each
exercise's two poses (`NNNN-relaxation.svg` and `NNNN-tension.svg`) were
rasterized, cropped to the same box so they stay aligned, recoloured for
monochrome display and vector-traced with potrace into a single path per pose,
the same treatment Workout Guide gives its Everkinetic frames. Those files hold
two lines instead of three.

**From Open Exercise Art.** `reverse-pec-deck` and `bayesian-cable-curl` start from
single drawings of [Open Exercise Art](https://github.com/AlexMollard/Open-Exercise-Art)
by Alex Mollard, under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/):
`reverse-pec-deck.svg` and `one-arm-cable-curl.svg`. The other two frames of each were made
by moving the arms and the machine parts of that same drawing; the body and the line weight
are unchanged.

**Drawn with a woman.** Files ending in `.f.txt` (`lateral-raise.f`, `squat.f`,
`incline-bench-press.f`) are adaptations made for StrideLift of the drawing with the same name.
Pose, camera, equipment and the three frames follow the original; the person was redrawn by
hand, and the body stands still between the frames. Plates, bar and bench lines come from the
original where possible. They stay under CC BY-SA 4.0. The sources are in `tools/art/`.

**Steadier pictures.** For version 1.12.0, 174 drawings were adapted by StrideLift with a script
(`tools/figure/oldfix.py`): all pictures of one exercise got the same line width, the feet stay in the
same place, and 13 of them lost a middle picture whose lines were far too thick or that was almost
empty. Poses and equipment are unchanged. They stay under CC BY-SA 4.0.

**New drawings.** The files in `assets/lines/` are not based on the drawings above. StrideLift computes
them from the free human body model of [MakeHuman](https://github.com/makehumancommunity/makehuman)
(CC0). They are part of StrideLift under its own licence. The sources are in `tools/figure/`.

**Adapted for the right equipment.** 19 drawings are adaptations made for StrideLift in December
2026, because the drawing used before showed other equipment than the exercise: seven kettlebell
drawings start from the dumbbell drawing of the same movement and `kettlebell-russian-twist` from
the plate one, `nordic-curl` lost its band, `donkey-calf-raise-bodyweight` its plate,
`smith-shoulder-press`, `dumbbell-incline-row`, `barbell-seated-calf-raise`,
`assisted-dip-kneeling`, `dumbbell-close-grip-press`, `flat-dumbbell-fly`, `flat-cable-fly`,
`smith-bulgarian-split-squat` and `barbell-bulgarian-split-squat` were put together from the
drawings of related exercises above, with new equipment lines. They stay under CC BY-SA 4.0.

16 more were put together the same way for the cable exercises added in December 2026. The body
and the pulley towers of `cable-lateral-raise` and `cable-rear-delt-fly` with newly drawn arms and
cables make `cable-high-to-low-fly`, `cable-low-to-high-fly`, `cable-chest-press`,
`cable-high-to-low-press`, `cable-low-to-high-press`, `single-arm-cable-fly`, `cable-y-raise`,
`cable-shoulder-press`, `high-cable-curl` and `cable-cross-body-triceps-extension`.
`half-kneeling-cable-pulldown` joins that body with the kneeling legs of
`half-kneeling-pallof-press`. `cable-squat`, `cable-side-bend`, `cable-triceps-kickback`,
`cable-lift` and `cable-external-rotation` are `dumbbell-sumo-squat`, `dumbbell-side-bend`,
`tricep-kickback`, `cable-woodchop` and `cable-internal-rotation` with the weight, cable or pulley
changed. They stay under CC BY-SA 4.0.

## Indian foods

The method of working out dishes from recipes, and the starting point for about 25 of the
recipes in `tools/indian_foods`, come from [health-app](https://github.com/shivamjaiswal011/health-app):

```
MIT License

Copyright (c) 2026 Shivam Jaiswal

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

Extra ingredient values are from USDA FoodData Central, which is in the public domain. The
drawings of these foods were made for StrideLift.

## Fonts

Stride Sans and Stride Display are fixed-weight cuts of Archivo, by the Archivo Project
Authors, under the SIL Open Font License (`assets/fonts/Archivo-OFL.txt`).

Nunito, used for scripts Archivo does not cover, by the Nunito Project Authors, under the SIL Open Font License
(`assets/fonts/Nunito-OFL.txt`).
