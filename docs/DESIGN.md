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

Cards 16, buttons and rows 12 to 14. Full circles only for start, pause and stop.

## Track lanes (`lib/widgets/track_lanes.dart`)

`TrackCard` draws the lanes. The yellow lap always means something: weekly goal on Home, load on Training load. One per screen.
