# packages/sync: merging two copies

Joins the data of two devices without losing anything. The app, the server and the MCP tool all use it, so they agree on the result.

| File | What it does |
|---|---|
| `lib/sync.dart` | The merge, backup file names, and a ledger of what changed when |
| `lib/detailed_muscles.dart` | Merging the finer muscle settings |
| `lib/merged_exercises.dart` | Old exercise ids and the ones that replaced them |
| `test/` | Its tests |

## How it merges

- Lists are joined by each item's `id`. That is why every saved item needs one.
- If both sides changed the same item, the newer change wins.
- A deletion is remembered in the ledger, so an old copy does not bring the item back.
- Settings that belong to one phone, such as theme or refresh rate, are not merged.

Backup names look like `gymmane-auto-<device>-<date>.zip`. Folder sync and Google Drive both use this name, so do not change it.
