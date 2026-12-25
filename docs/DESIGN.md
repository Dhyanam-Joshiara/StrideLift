# StrideLift design

**Idea:** a running track and a bar of iron. The logo is a running lane bent into an S with a weight plate on each end.

## Colour (`lib/theme/app_colors.dart`)

| Token | Dark | Light | Use |
|---|---|---|---|
| `kTrack` | `#1B49D8` | `#1B49D8` | The one hero card per screen |
| `kBib` | `#FFC933` | `#FFC933` | Main action on the track card, lap progress |
| `ember` | `#FFC933` | `#1B49D8` | Main buttons and selected states |
| `accent` | `#86ABFF` | `#1B49D8` | Links, icons, first chart line |
| `bg` | `#0B1220` | `#EEF2F9` | Page |
| `bgRaised` | `#151F31` | `#FFFFFF` | Cards |

A test keeps text at 4.5:1 contrast or better on pages and cards, and hint text at 3:1.

## Type (`lib/theme/app_theme.dart`)

Stride Display (wide, heavy) from 24 px up, for titles and scoreboard numbers. Stride Sans below that.

## Shape

New look: cards 20, pills and main buttons fully round. Pages that still have the old look: cards 16, buttons and rows 12 to 14.

## Track lanes (`lib/widgets/track_lanes.dart`)

`TrackCard` draws the lanes. The yellow lap always means something, for example the load on Training load. One per screen.

## The parts of the new look (`lib/widgets/look/`)

Screens put these parts together and do not draw their own copies. Each one gets plain values, keeps no app data and can be read by a screen reader. All fit at 320 px width with text size 1.6, in dark, black and light.

| Part | What it is for |
|---|---|
| `LookIcon` | 61 own icons: one line in the text colour, one solid part in yellow (dark) or blue (light). Plain actions such as close, back or share stay with Phosphor |
| `Ground` | One coloured top area and the calm sheet below. `bridge` is a card that lies half on each. `pinned` is the small header after scrolling. With it: `GroundButton`, `GroundBar`, `GoButton` |
| `BibCard` | The race number: how many workouts, what is next, start. Always straight |
| `LineTrack`, `LineTrackView` | The line of a run, of a programme or of a race. Stops are done, now or to come |
| `WeekLines` | The week as a blue lift line and a yellow run line, joined on a day with both |
| `RunLineChart` | One or two lines over weeks or months. Better is always higher, dots bridge a gap in the data |
| `Lanes`, `LaneSteppers` | Sets as numbered lanes |
| `BigClock` | The rest with its runner, or "Your turn" |
| `SignCard` | A yellow sign with an inner border |
| `Thali` | A meal as a plate, up to six foods, the rest as a number |
| `Laps` | One oval for each week in a row, the last one still being run |
| `Loads` | Lifted weight as bags of rice or auto-rickshaws |
| `BigFace` | The five faces, changing in 220 ms |

`test/look_gallery_test.dart` draws every part. To get the pictures: `LOOK_OUT=/some/folder flutter test test/look_gallery_test.dart`.

### Colours of the grounds

| Ground | Colour | Text | Use |
|---|---|---|---|
| `GroundTone.track` | `#1B49D8` | white | Overview: Home, Progress |
| `GroundTone.tartan` | `#A93A1E` | white | Lifting |
| `GroundTone.bib` | `#FFC933` | ink | Running |
| `GroundTone.leaf` | `#0B5F43` | white | Food |
| `GroundTone.mood(1 to 5)` | the mood scale | ink | Sleep and mood |

Main buttons use `gc.go` and `gc.onGo`, yellow in every mode. In light mode the yellow line has an ink edge, because yellow alone is too faint on white. `test/look_colors_test.dart` guards the contrast.

### The line of a run stays light

Only the row you are in changes every second. It listens to its own value (`now`), so the 42 stops of a marathon are neither built nor painted again. Pass the list of stops again only when a stop changes. A test counts this.

### Why icons are drawn and not a font

A font has one colour for each letter, so every icon would need two letters on top of each other and a build tool for each change. The paths are read once and kept.

### What the lifted weight is compared with

| Thing | Weight we use | Where it comes from |
|---|---|---|
| Auto-rickshaw | 400 kg | Bajaj gives its RE an empty weight of 362 kg (petrol) to 398 kg (CNG). We could read these numbers only in search results, not on the page itself |
| Big bag of rice | 25 kg | A usual size in Indian shops and markets, seen in shop listings. There is no rule behind it |

Under 800 kg you see bags of rice, from 800 kg on auto-rickshaws. One picture stands for 1, 5, 10, 50 or more, so there are never more than twelve. From 100 on the count is rounded. It says "about as heavy as", because it is a picture and not a measurement.
