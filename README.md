# tigr-tray

System tray icon with tooltip, context menu and click events for Tigr programs.

Ported from [`tray-icon`](https://github.com/tauri-apps/tray-icon) (MIT OR Apache-2.0).  
Windows backend: `Shell_NotifyIconW` via a hidden message-only window.  
Linux: stub (requires `libappindicator3` or D-Bus; returns an error if unavailable).

## Install

```sh
daomai install tigr-tray
```

## Usage

```tigr
import tray

menu: tray.TrayMenu = tray.TrayMenu{items: [
    tray.TrayMenuItem{id: "open", label: "Open", enabled: true},
    tray.TrayMenuItem{id: "quit", label: "Quit",  enabled: true},
]}
h: i64 = tray.tray_create("My App", "")
tray.tray_set_menu(h, menu)

running: bool = true
while running:
    ev: tray.TrayEvent = tray.tray_poll_event(h, 500)
    if ev.kind == "menu_item" and ev.item_id == "quit":
        running = false
    elif ev.kind == "click":
        print("tray clicked")

tray.tray_destroy(h)
```

## API

```tigr
TrayMenuItem: {id str, label str, enabled bool}
TrayMenu:     {items list[TrayMenuItem]}
TrayEvent:    {kind str, item_id str}   # kind: "click" | "right_click" | "menu_item" | ""

def tray_create(tooltip str, icon_path str="") -> i64
def tray_set_tooltip(handle i64, tooltip str)
def tray_set_menu(handle i64, menu TrayMenu)
def tray_poll_event(handle i64, timeout_ms i64) -> TrayEvent   # empty kind on timeout
def tray_destroy(handle i64)
```

## Platform notes

- **Windows x64**: fully implemented via `Shell_NotifyIconW`, `CreateWindowExW`, `TrackPopupMenu`.
- **Linux x64**: stub — raises `OSError` with a message directing you to `libappindicator3`.

## License

MIT OR Apache-2.0.  
Upstream copyright: Tauri contributors (tray-icon crate).  
See `LICENSE-MIT` and `LICENSE-APACHE`.
