@echo off
setlocal

:: Configuration
set "TARGET_URL=https://portal.example.org"
set "EDGE_PATH=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"

if not exist "%EDGE_PATH%" (
    set "EDGE_PATH=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
)

echo [*] Terminating existing browser instances...
taskkill /F /IM msedge.exe >nul 2>&1

echo [*] Launching hardened Edge Kiosk session...
start "" "%EDGE_PATH%" ^
  --kiosk "%TARGET_URL%" ^
  --edge-kiosk-type=fullscreen ^
  --no-first-run ^
  --disable-features=msEdgeSidebarV2,Translate ^
  --disable-pinch ^
  --overscroll-history-navigation=0 ^
  --kiosk-idle-timeout-minutes=0

endlocal
