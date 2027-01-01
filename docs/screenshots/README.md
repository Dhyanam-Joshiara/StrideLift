# docs/screenshots: pictures for the README

The banner and the twelve screenshots on the main page. They show the real app with made-up sample data.

## Files

| File | What it shows |
|---|---|
| `banner.png` | Logo, motto and three screens |
| `home.webp` | Home with today's plan |
| `workout.webp` | A workout in progress |
| `exercise.webp` | An exercise and the muscles it works |
| `run.webp` | A run being recorded |
| `friends.webp` | The week as a race between friends |
| `feed.webp` | The feed with a workout picture |
| `parts.webp` | Exercises for one part of a muscle |
| `guide.webp` | A step by step guide |
| `food.webp` | Food with Indian dishes |
| `races.webp` | A race programme as a line of weeks |
| `mood.webp` | Sleep and mood |
| `progress.webp` | Progress |

## Replacing one

The pictures were rendered from the real widgets in a temporary widget test: load the fonts from `FontManifest.json`, fill `fit` with sample data, and save a `RepaintBoundary` with `toImage`. Screens were 393 x 852, saved as WebP 480 px wide. A phone screenshot works too.

## Pitfalls

- Never use a real person's data.
- Keep the same size for all of them, and keep files small.
- Do not commit the temporary test.
