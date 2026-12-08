







@echo off
setlocal
cd /d "%~dp0"
where python >nul 2>&1
if errorlevel 1 (
  echo Python 3 is required to serve this website locally.
  pause
  exit /b 1
)
start "" powershell.exe -NoProfile -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:8765/index.html'"
python -m http.server 8765 --bind 127.0.0.1
