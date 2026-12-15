# tigr_tray module map

## Import name

`tray`

## Public API

```tigr
import tray

# Types
tray.TrayMenuItem(id: str, label: str, enabled: bool)
tray.TrayMenu(items: list[TrayMenuItem])
tray.TrayEvent(kind: str, item_id: str)

# Functions
tray.tray_create(tooltip: str, icon_path: str = "") -> i64
tray.tray_set_tooltip(handle: i64, tooltip: str)
tray.tray_set_menu(handle: i64, menu: TrayMenu)
tray.tray_poll_event(handle: i64, timeout_ms: i64) -> TrayEvent
tray.tray_destroy(handle: i64)
```

## TrayEvent.kind values

| kind | description |
|------|-------------|
| `""` | timeout / no event |
| `"click"` | left-button click on the icon |
| `"right_click"` | right-button click (no menu, or menu dismissed) |
| `"menu_item"` | menu item selected; `item_id` names which one |

## Files

| file | purpose |
|------|---------|
| `tray/__init__.tg` | public API; re-exports types, calls Windows backend |
| `tray/_types.tg` | shared data classes (TrayMenuItem, TrayMenu, TrayEvent) |
| `tray/_win.tg` | Windows backend: Shell_NotifyIconW + hidden HWND |
| `tray/_linux.tg` | Linux stub: raises OSError with guidance (not imported by `tray`) |
| `tray/docs/` | user documentation |
| `tray/LICENSE-MIT`, `tray/LICENSE-APACHE` | licences |
| `tests/test_tray.tg`, `tests/run_tests.ps1` | tests (Windows x64) |

## Upstream

Concept and API ported from `tray-icon` crate (MIT OR Apache-2.0)  
https://github.com/tauri-apps/tray-icon
