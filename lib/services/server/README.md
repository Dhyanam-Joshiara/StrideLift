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

## Changing it

Anything you add to `transport_web.dart` needs the same method in `transport_stub.dart`, or phone builds fail. Not tested since the fork.
