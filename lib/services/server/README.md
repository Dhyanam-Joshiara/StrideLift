# lib/services/server: the web version

Used only when StrideLift runs in a browser from someone's own server. The phone app never uses it.

## Files

| File | What it does |
|---|---|
| `server_link.dart` | Keeps the browser and the server in step: loads, saves, retries when offline. |
| `transport.dart` | Picks the right version below. |
| `transport_stub.dart` | Does nothing. Used on phones. |
| `transport_web.dart` | Real requests from the browser. |

The server itself is in [`server/`](../../../server/README.md).
