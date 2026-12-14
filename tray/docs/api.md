# API reference

All names are available from `import tray` or `from tray import ...`.

## Functions

| Signature | Description |
|---|---|
| `tray_create(tooltip: str, icon_path: str = "") -> i64` | Add an icon and return its handle. Raises `OSError` on failure. |
| `tray_set_tooltip(handle: i64, tooltip: str) -> None` | Change the tooltip. |
| `tray_set_menu(handle: i64, menu: TrayMenu) -> None` | Replace the context menu. |
| `tray_poll_event(handle: i64, timeout_ms: i64) -> TrayEvent` | Wait for the next event. |
| `tray_destroy(handle: i64) -> None` | Remove the icon and free its window. |

See [Usage](usage.md) for invalid handles and [Menu and events](menu-and-events.md) for polling.

## Types

| Type | Fields |
|---|---|
| `TrayMenuItem(id: str, label: str, enabled: bool)` | `id`, `label`, `enabled` (not applied yet) |
| `TrayMenu(items: list[TrayMenuItem])` | `items` |
| `TrayEvent(kind: str, item_id: str)` | `kind`, `item_id` |

## Constants

| Name | Type | Description |
|---|---|---|
| `VERSION` | `str` | version string of the module |
