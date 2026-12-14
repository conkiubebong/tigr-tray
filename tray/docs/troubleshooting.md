# Troubleshooting

| Symptom | Cause and fix |
|---|---|
| Clicks and menu do nothing | Events are processed only inside `tray_poll_event`. Call it in a loop, on the thread that created the icon. |
| The default icon appears instead of yours | The `.ico` file could not be loaded. Check the path; a relative path depends on the current directory. |
| A disabled item can still be clicked | `enabled` is not applied yet. See [Menu and events](menu-and-events.md). |
| The icon is gone after Explorer restarted | The module does not add it again. Destroy the handle and create a new one, or restart the program. |
| `OSError` from `tray_create` | The message names the Windows call that failed and its error code. |
| The icon is not visible on the taskbar | Windows may keep new icons in the hidden-icons overflow area. |
