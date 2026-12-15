# tigr_tray

System tray (notification area) icon with a context menu and click events for Tigr. Windows x64 only.

## Install

```
daomai install tigr_tray
```

## Quick start

Shows an icon for up to 30 seconds, or until you choose "Quit" from its right-click menu.

```tigr
import tray

def main() -> None:
    h: i64 = tray.tray_create("My App")
    tray.tray_set_menu(h, tray.TrayMenu([tray.TrayMenuItem("quit", "Quit", True)]))
    polls: int = 0
    while polls < 60:
        ev: tray.TrayEvent = tray.tray_poll_event(h, i64(500))
        if ev.kind == "menu_item" and ev.item_id == "quit":
            break
        polls += 1
    tray.tray_destroy(h)

main()
```

## Imports

| Import | Gives | Docs |
|---|---|---|
| `tray` | create, update and remove an icon; menu; events | [Usage](tray/docs/usage.md), [Menu and events](tray/docs/menu-and-events.md), [API](tray/docs/api.md) |

Full index: [tray/docs/README.md](tray/docs/README.md). Licence: MIT or Apache-2.0 ([MIT](tray/LICENSE-MIT), [Apache-2.0](tray/LICENSE-APACHE)).
