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
| `RaceLanes` | People next to each other: a runner per lane, "You" in yellow, free lanes for friends to come |
| `BigFace` | The five faces, changing in 220 ms |

`test/look_gallery_test.dart` draws every part. To get the pictures: `LOOK_OUT=/some/folder flutter test test/look_gallery_test.dart`.

### Colours of the grounds

| Ground | Colour | Text | Use |
|---|---|---|---|
| `GroundTone.track` | `#1B49D8` | white | Overview: Home, Progress |
| `GroundTone.tartan` | `#A93A1E` | white | Lifting |
| `GroundTone.bib` | `#FFC933` | ink | Running |
| `GroundTone.leaf` | `#0B5F43` | white | Food |
| `GroundTone.club` | `#6A2C70` | white | Friends and groups |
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

## The workout (`lib/widgets/workout/`, `lib/screens/session_screen.dart`)

One question decides here: what does a tired person with sweaty hands need at this moment?

| File | What is in it |
|---|---|
| `workout_ground.dart` | The red top: leave, time, pause, menu, Finish, the strip, the name, the rest clock, "Your turn", the clock of a hold, start and length of a past workout |
| `workout_lanes.dart` | The sets as lanes with everything a set can do |
| `workout_hints.dart` | The one hint row |
| `set_sheet.dart` | Kind, own rest, note, copy, delete, lighter part |
| `set_words.dart` | "8 reps with 40 kg", the number of a set, and which lane is chosen or open |

- **The main button** stays in one place and says which set it ticks. For 0.8 seconds after any tick it does nothing, so a double tap cannot tick the next set.
- **Done sets are one line.** Tap one to change it or to take the tick away. Tap a set to come to do it next. The three dots under the number open everything else, so do a long press and the swipes.
- **Folding.** When the done sets do not fit, they become one lane, "6 sets done". The current set stays in sight. Tap the lane to see them all.
- **Steppers** stand side by side only when the longest number of the exercise fits. This is decided for the whole exercise, so a button never moves away under the finger.
- **One hint at a time:** pain, exercises left from last time, weight hint, muscle part, your progression rule, first time, notes, the hint you already used. The rest waits behind "+1".
- **Finish** is in the head. On the smallest phone with large text it is the first row of the menu. It is also at the end of the page, and the main button says it after the last set.
- **Scrolling:** the head stays, and shows the rest when the big clock is out of sight.
- **List layout** and past workouts have a circle for every set.

The finish page and a lift from the history use `lib/widgets/lift_done.dart`. The number is the count of all workouts and runs up to that day. The figure is the one from the profile, yellow for the main muscles and pale for the helpers.
