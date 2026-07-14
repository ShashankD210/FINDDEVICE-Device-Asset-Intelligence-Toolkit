# FINDDEVICE — Device & Asset Intelligence Toolkit

A desktop application that combines device scanning, asset inventory management, and OSINT reconnaissance tools into a native windowed interface.

## What This Repo Contains

- `device-asset-toolkit-linux` — Pre-built Linux binary (PyInstaller one-file build, rebuilt for this system)
- `device-asset-toolkit.html` — Standalone HTML version
- `device-toolkit/` — Source code and build scripts

### `device-toolkit/` contents

- `app.py` — Python entry point using **pywebview** to open the HTML UI in a native window
- `assets/index.html` — Complete UI: device scan, asset inventory, recon tools reference
- `requirements.txt` — Dependencies: `pywebview`, `pyinstaller`
- `build_macos.sh` — macOS build script
- `build_windows.bat` — Windows build script

## Environment Verified

**Tested environment:**
- OS: Parrot Linux 7.0.9 (Debian 13 based)
- Python: 3.13.5
- Architecture: x86_64

**Runtime requirements (verified):**
- GTK 3.24 with WebKit2GTK 4.1
- `python3-gi` (PyGObject / `gi` module)
- `python3-qtpy` (Qt abstraction layer, if using Qt backend)

**Python dependencies:**
- `pywebview 6.2.1`
- `pyinstaller 6.21.0`

## Running the Binary

```bash
chmod +x device-asset-toolkit-linux
./device-asset-toolkit-linux
```

The binary launches a native window with no external browser chrome. The only outbound network call is a public IP/geolocation lookup on the "Device scan" tab.

## Running from Source

```bash
cd device-toolkit
python -m venv .venv          # Create virtual environment
source .venv/bin/activate     # Or: .venv/bin/activate on Linux/macOS
pip install -r requirements.txt
python app.py
```

**Important — Linux backend:** Source launches must use the GTK backend. This is enforced in the source; no manual backend selection is required.

## Build Instructions

### Linux
```bash
cd device-toolkit
pip install -r requirements.txt
pyinstaller --onefile --windowed --name device-asset-toolkit-linux --add-data "assets:assets" app.py
```

### macOS
```bash
cd device-toolkit
./build_macos.sh
```

### Windows
```
cd device-toolkit
build_windows.bat
```

## Verification Results

### Module & Tool Tests

| Module / Tool | Result | Details |
|---------------|--------|---------|
| `device-toolkit/app.py` | **PASS** | Syntax valid (`py_compile` clean), imports OK |
| `app.py` functions | **PASS** | `main()`, `resource_path()` callable and tested |
| `device-toolkit/assets/index.html` | **PASS** | JS syntax valid, all 12 functions present |
| `device-asset-toolkit.html` | **PASS** | JS syntax valid, identical to source HTML |
| `build_macos.sh` | **PASS** | Bash syntax valid |
| `requirements.txt` | **PASS** | Lists `pywebview`, `pyinstaller` correctly |

### JS Function Tests

| Function / Logic | Result |
|------------------|--------|
| `showTab` | **PASS** |
| `metricCard` | **PASS** |
| `parseUA` | **PASS** (Windows/macOS user agents parsed correctly) |
| `runScan` | **PASS** |
| `loadAssets` / `saveAssets` | **PASS** |
| `daysUntil` | **PASS** (future date math + null handling) |
| `esc` HTML escaping | **PASS** |
| `renderAssets` | **PASS** |
| `addAsset` / `removeAsset` | **PASS** |

### Binary & Runtime Tests

| Check | Result | Notes |
|-------|--------|-------|
| Binary file type | **PASS** | ELF 64-bit executable |
| Binary permissions | **PASS** | Executable flag set |
| Binary dependencies (`ldd`) | **PASS** | 0 missing shared libraries |
| Binary launch | **PASS** | Runs successfully; `timeout` exit 124 expected for GUI app |
| Tab click / event handling | **PASS** | All tabs and buttons respond in pywebview GTK backend |
| Source launch (GTK backend) | **PASS** | Backend loads cleanly; main-thread requirement is expected |

## Fixes Applied During Verification

1. **Backend selection bug:** The original `app.py` called `webview.start()` without a backend hint. On Linux with a mixed Qt/GTK system this printed a Qt import traceback before starting GTK. Fixed by passing `gui='gtk'` explicitly on Linux.
2. **Binary permissions:** `device-asset-toolkit-linux` was not executable; fixed with `chmod +x`.
3. **Binary library mismatch:** The original bundled binary failed on this system with GTK/WebKit symbol errors (`g_variant_builder_init_static`, `webkit_get_major_version`). Rebuilt locally with PyInstaller 6.21.0 so GTK and WebKit2GTK resolve against the system libraries.
4. **Virtual environment:** When `pip` failed due to PEP 668, the env was recreated with `--system-site-packages` so pywebview can access GTK3 and PyQt5 system bindings.
5. **Tab click reliability (pywebview GTK):** Inline `onclick` handlers were replaced with `addEventListener` and event delegation. This fixes tab switching and button clicks in the pywebview GTK/WebKitGTK backend, including the Recon tools tab.
6. **HTML escaping in Recon tools:** The OSINT tool list now uses the existing `esc()` function when rendering tool names and descriptions, preventing potential DOM issues from special characters.

## Usage

### Device Scan Tab
Reads local device info (OS, browser, screen, CPU cores, memory, touch, timezone). Performs one outbound call to `ipapi.co` to show public IP, location, and ISP.

### Asset Inventory Tab
Add and manage devices. Data persists in browser localStorage. Highlights warranties expiring within 60 days.

### Recon Tools Tab
Static curated list of named open-source OSINT projects for authorized engagements.

## Network Policy

The app has one deliberate outbound call: public IP/geolocation lookup on the Device Scan tab. All other data is local.
