#!/bin/bash
# Run this on a Mac with Python 3.9+ installed (python.org or `brew install python`).
# Produces dist/device-asset-toolkit-macos

set -e
pip3 install -r requirements.txt
pyinstaller --onefile --windowed --name device-asset-toolkit-macos --add-data "assets:assets" app.py

echo ""
echo "Done. Find the executable in the dist folder."
echo "First launch: right-click the file -> Open, to bypass the unsigned-app warning."
