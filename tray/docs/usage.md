# Usage

## Create and remove an icon

`tray_create` adds an icon and returns a positive handle. It raises `OSError` if the icon cannot be added. `tray_destroy` removes it.

```tigr
import tray

def main() -> None:
    try:
        h: i64 = tray.tray_create("My App")
        print("icon added")
        tray.tray_destroy(h)
    except OSError as e:
        print(str(e))

main()
```

## Icon file

The second argument of `tray_create` is the path of an `.ico` file. With `""` (the default), or if the file cannot be loaded, the standard Windows application icon is used. No error is raised for a bad path.

The icon is chosen at creation. To change it, destroy the icon and create a new one.

```tigr
import tray

def main() -> None:
    h: i64 = tray.tray_create("My App", "app.ico")
    tray.tray_destroy(h)

main()
```

## Tooltip

The tooltip is shown when the cursor rests on the icon. Text longer than 127 UTF-16 code units is cut off.

```tigr
import tray

def main() -> None:
    h: i64 = tray.tray_create("Starting")
    tray.tray_set_tooltip(h, "Ready")
    tray.tray_destroy(h)

main()
```

## More than one icon

Each call to `tray_create` returns its own handle, with its own menu and event queue.

## Invalid handles

A handle that was never created or was already destroyed is ignored: the setters and `tray_destroy` do nothing, and `tray_poll_event` returns an empty event at once, without waiting. A later `tray_create` can reuse the number of a destroyed handle.
