@echo off
echo Restoring qBittorrent registry settings...
echo.

reg import "%~dp0magnet-HKCU.reg"
reg import "%~dp0torrent-HKCU.reg"
reg import "%~dp0qBittorrent-HKLM.reg"
reg import "%~dp0torrent-HKLM.reg"

echo.
echo Done! Restarting Explorer...
taskkill /f /im explorer.exe
start explorer.exe

echo.
echo Registry restored successfully!
pause
