# Menu and events

## Context menu

`tray_set_menu` replaces the menu shown on right-click. Each `TrayMenuItem` has an `id` (returned in the event), a `label` (shown to the user) and `enabled`.

`enabled` is stored on the item but not applied yet: every item can be clicked. Ignore the event in your code, or leave the item out of the menu. Separators, submenus and check marks are not available.

## Polling

Events are collected only while you call `tray_poll_event`, so call it regularly, from the thread that created the icon. It returns as soon as there is an event, or an event with `kind == ""` after about `timeout_ms` milliseconds. A timeout of 0 checks once and returns.

The wait is approximate: it sleeps in 10 ms steps and Windows may sleep longer. While the context menu is open, the call does not return until the menu is closed, whatever the timeout.

## Event kinds

| `kind` | Meaning | `item_id` |
|---|---|---|
| `""` | no event before the timeout | `""` |
| `"click"` | left button pressed on the icon (a double-click gives two of these) | `""` |
| `"right_click"` | right click with no menu set, or the menu was closed without a choice | `""` |
| `"menu_item"` | a menu item was chosen | the item's `id` |

Each icon holds up to 63 unread events; after that the oldest is dropped.

## Example

The program stops when "Quit" is chosen, or after 120 polls (about a minute if nothing happens).

```tigr
from tray import TrayMenu, TrayMenuItem, TrayEvent
from tray import tray_create, tray_set_menu, tray_poll_event, tray_destroy

def main() -> None:
    h: i64 = tray_create("My App")
    tray_set_menu(h, TrayMenu([
        TrayMenuItem("hello", "Say hello", True),
        TrayMenuItem("quit", "Quit", True),
    ]))
    polls: int = 0
    while polls < 120:
        ev: TrayEvent = tray_poll_event(h, i64(500))
        if ev.kind == "click":
            print("clicked")
        elif ev.kind == "menu_item":
            if ev.item_id == "quit":
                break
            print("chosen: " + ev.item_id)
        polls += 1
    tray_destroy(h)

main()
```
