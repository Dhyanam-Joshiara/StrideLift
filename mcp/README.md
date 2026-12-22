# mcp: ask an AI about your training

A small program for your computer that lets an AI app read a backup and answer questions such as "how did my bench press go this month?". It only reads. Inherited from GymMane.

| Path | What it is |
|---|---|
| `bin/gymmane_mcp.dart` | Starts it |
| `lib/src/server.dart` | The questions it can answer |
| `lib/src/source.dart` | Finds and opens the backup |
| `lib/src/log.dart` | Turns the backup into sessions, records and trends |
| `test/` | Its tests |

It works with zip backups exported from StrideLift (Settings, Data, Export backup). It does not read Google Drive. Setup: [`MCP.md`](../MCP.md).
