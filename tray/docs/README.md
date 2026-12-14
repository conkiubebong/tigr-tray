# tigr-tray documentation

- [Usage](usage.md): create an icon, set the icon file and tooltip, remove it.
- [Menu and events](menu-and-events.md): context menu, polling, event kinds.
- [API reference](api.md): every public name.
- [Troubleshooting](troubleshooting.md): known limitations and common surprises.

## Platforms

| Platform | Status |
|---|---|
| Windows x64 | Supported, through `Shell_NotifyIconW` |
| Linux x64 | Not supported |
| Android ARM64 | Not supported |

`import tray` always loads the Windows backend. The repository has a Linux stub (`tray/_linux.tg`) that raises `OSError`, but `tray` does not use it.

## Where the code is

The [module map](../MODULE_MAP.md) lists each file and the public names. The module is a port of the concept and API of the [tray-icon](https://github.com/tauri-apps/tray-icon) crate; it covers only what these pages describe.
