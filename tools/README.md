# tools: helpers for developers

Scripts that prepare files for the app. They are not part of the app.

| Folder | What it does |
|---|---|
| [`figure/`](figure/README.md) | Draws all exercises, a man and a woman, from a real 3D body |
| [`body/`](body/README.md) | Draws the woman's figure and cuts both body drawings into muscle parts |
| [`indian_foods/`](indian_foods/README.md) | Works out the nutrition of Indian foods from recipes and draws their pictures |
| `wiki.py` | Run by GitHub: copies the guides in `docs` into the wiki. A new guide must be added to `GROUPS` in it |
| `check_tag.sh` | Run by GitHub at the start of a release: stops it when the tag and the version in the code differ, as after a forgotten merge |
| `update_file.sh` | Run by GitHub after a release build: writes and attaches `update.json`, the small file the app checks for updates |

## Adding a tool

Give it its own folder with a README saying what it reads, what it writes and how to run it.
