# Device & asset intelligence — desktop app

A native desktop wrapper (via pywebview) around the device-scan / asset-inventory / recon-tools reference tool.

## Already built for you

- `device-asset-toolkit-linux` — ready to run on Linux. `chmod +x` it if needed, then double-click or run from a terminal.

## Building for Windows or macOS

PyInstaller builds a native binary for whatever OS it runs on — it can't cross-compile a Windows `.exe` from Linux or a Mac `.app` from Windows. So to get those, run the matching script on that OS:

### Windows
1. Install Python 3.9+ from python.org (check "Add to PATH" during install).
2. Copy this whole folder to the Windows machine.
3. Double-click `build_windows.bat` (or run it from a command prompt).
4. Find `device-asset-toolkit-windows.exe` in the new `dist` folder.

Windows 10/11 already ships the WebView2 runtime the app needs, so nothing else to install.

### macOS
1. Install Python 3.9+ (from python.org, or `brew install python`).
2. Copy this whole folder to the Mac.
3. In Terminal: `cd` into the folder, then run `./build_macos.sh`.
4. Find `device-asset-toolkit-macos` in the new `dist` folder.
5. First launch: right-click the file → "Open" → "Open" again, since it isn't signed with an Apple developer certificate — Gatekeeper blocks unsigned apps on a plain double-click.

## What's inside

- `app.py` — opens `assets/index.html` in a native window (no browser chrome).
- `assets/index.html` — the actual tool: device scan, asset inventory (saved locally via the browser's storage), and a static list of recon tools.
- The only outbound network call the app makes is a public IP/geolocation lookup for the device it's running on, on the "Device scan" tab.

## Rebuilding after edits

Edit `assets/index.html`, then re-run the build script for your OS.
