# The street map behind the route

## Where it shows

| Place | What you see |
|---|---|
| While running, walking, hiking or riding (route view) | Map under the line, follows the whole route |
| Just finished and finished activity, saved routes (top card) | Map under the line |
| Tap a map | Large map: drag, pinch, double tap, plus, minus, show the whole route |
| Lists, small pictures, stickers and shared pictures | The drawn line only |

Until tiles are there, and whenever there are none (offline), the drawn line stays as before. No error messages.

## Privacy

The app asks once, where the first map would be: "Show the map" or "Only my line". No tile is asked from the internet before a yes. The tile server sees the IP address and which squares of the map were asked for, so roughly the area, including where the route starts. The route itself is never sent.

The choice can be changed in Settings, Training, "Street map behind your route", or in the route look sheet on the route card. It is saved with the data and backups (`mapOn`, `mapServer`) and is not sent to the watch.

Shared pictures never include the map, so a picture cannot show where a route started through street names. The app has no setting that cuts off the start or end of a route. If map pictures are ever offered for sharing, that has to be built first.

## Tile policy

Source: https://operations.osmfoundation.org/policies/tiles/ . The page could not be reached when this was built, so these rules come from memory of it. Check them against the page before a release.

| Rule | In the app |
|---|---|
| Name the app | `User-Agent: StrideLift/<version> (+project address)`, no personal data. A browser sets its own |
| Attribution | "© OpenStreetMap contributors" on every map with tiles, opens openstreetmap.org/copyright |
| Cache | 7 days on disk, longer if the server says so, 50 MB at most, oldest removed first. Old tiles are used when offline |
| No bulk download, no prefetch | Only the squares on screen |
| Parallel requests | 2 |
| Zoom | 19 at most |
| Errors | Wait 30 seconds, doubling up to 10 minutes. After 403, 418 or 429 no requests for 10 minutes |
| Server must be changeable | See below |

The tile cache is in the app's cache folder, so it is not in backups. "Reset all data" deletes it.

OpenStreetMap's public server is run on donations and has no promise of service. It can block an app that causes too much load. With many users, move to a paid provider or an own server.

## Changing the server

For everyone: `kOsmTileUrl` in `lib/services/map_tiles.dart`. It is the only place. A provider with other data or a key needs its own attribution text (`MapCredit` in `lib/widgets/route_map.dart`) and new words in the question (`mapAskBody`, `mapSettingHint`).

For one person: Settings, Training, "Map server". An https address with `{z}`, `{x}` and `{y}`.

## Code

| File | Job |
|---|---|
| `lib/models/map_math.dart` | Web Mercator, camera, which tiles are visible |
| `lib/services/map_tiles.dart` | Consent gate, requests, disk and memory cache |
| `lib/widgets/route_map.dart` | Painter, credit, question, large map |

While the app is hidden nothing is requested. The map is redrawn when the position changes; the only animation is a 220 ms fade when a tile arrives.

Dark theme: tiles are inverted in lightness and toned down with a colour matrix.
