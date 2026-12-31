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

Since version 1.12.0 all exercise drawings in `assets/lines/` are made for StrideLift. They are
computed from the free human body model of [MakeHuman](https://github.com/makehumancommunity/makehuman)
(CC0) and are part of StrideLift under its own licence. The sources are in `tools/figure/`.

**Earlier versions.** Versions 1.0.0 to 1.11.0, and the history of this repository, contain drawings in
`assets/art/` from [Workout Guide](https://github.com/bryllim/workout-guide) by
[Bryl Lim](https://bryllim.com), from [Everkinetic](https://github.com/everkinetic/data) and from
[Open Exercise Art](https://github.com/AlexMollard/Open-Exercise-Art) by Alex Mollard, all under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), partly adapted by us. They stay under
that licence. Many thanks: without them the app would not have started with pictures.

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

## Photos in posts

Photos are made smaller with [image](https://pub.dev/packages/image) by Brendan Duncan, under the MIT licence.

## Fonts

Stride Sans and Stride Display are fixed-weight cuts of Archivo, by the Archivo Project
Authors, under the SIL Open Font License (`assets/fonts/Archivo-OFL.txt`).

Nunito, used for scripts Archivo does not cover, by the Nunito Project Authors, under the SIL Open Font License
(`assets/fonts/Nunito-OFL.txt`).
