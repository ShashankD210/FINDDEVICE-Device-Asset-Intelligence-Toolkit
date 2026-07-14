@echo off
REM Run this on a Windows machine with Python 3.9+ installed (python.org or Microsoft Store).
REM Produces dist\device-asset-toolkit-windows.exe

pip install -r requirements.txt
pyinstaller --onefile --windowed --name device-asset-toolkit-windows --add-data "assets;assets" app.py

echo.
echo Done. Find the executable in the dist folder.
pause
