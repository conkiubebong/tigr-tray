# tigr-tray

System tray icon with context menu and click events for Tigr. Windows x64 backend via `Shell_NotifyIconW`; Linux support is a stub.

## Install

```
daomai install tigr-tray
```

## Quick start

```tigr
import tray

h = tray.tray_create("My App")
tray.tray_set_menu(h, tray.TrayMenu([
    tray.TrayMenuItem("quit", "Quit", True),
]))
while True:
    ev = tray.tray_poll_event(h, 500)
    if ev.kind == "menu_item" and ev.item_id == "quit":
        break
tray.tray_destroy(h)
```

## API

### `tray_create(tooltip: str, icon_path: str = "") -> i64`
Create a tray icon. `tooltip` is shown when the cursor rests on the icon. `icon_path` is a path to a `.ico` file; pass `""` for the default application icon. Returns a positive handle, or raises `OSError` on failure.

### `tray_set_tooltip(handle: i64, tooltip: str) -> None`
Update the tooltip text of an existing tray icon.

### `tray_set_menu(handle: i64, menu: TrayMenu) -> None`
Replace the context menu of an existing tray icon.

### `tray_poll_event(handle: i64, timeout_ms: i64) -> TrayEvent`
Wait up to `timeout_ms` milliseconds for the next tray event. Returns a `TrayEvent` with `kind == ""` when the timeout expires with no event.

### `tray_destroy(handle: i64) -> None`
Remove the tray icon and free all associated resources.

### `TrayMenuItem`
One entry in the context menu: `id: str`, `label: str`, `enabled: bool`.

### `TrayMenu`
Context menu: `items: list[TrayMenuItem]`.

### `TrayEvent`
An event from `tray_poll_event`.
- `kind: str` — `""` (timeout), `"click"` (left-button), `"right_click"`, or `"menu_item"`
- `item_id: str` — the menu item `id` when `kind == "menu_item"`

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ❌ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
