@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Kindle Logic Play Server (Port 8001)

echo ========================================================
echo   Kindle Logic Play - Local Web Server (Port 8001)
echo ========================================================
echo.

for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -match 'Wi-Fi|WLAN' -and $_.AddressState -eq 'Preferred' } | Select-Object -First 1 -ExpandProperty IPAddress)"`) do set LAN_IP=%%i

if "%LAN_IP%"=="" (
  for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -like '192.168.*' -and $_.AddressState -eq 'Preferred' } | Select-Object -First 1 -ExpandProperty IPAddress)"`) do set LAN_IP=%%i
)

if not "%LAN_IP%"=="" (
  echo   Kindle URL:  http://%LAN_IP%:8001
) else (
  echo   Could not auto-detect Wi-Fi IPv4. Check ipconfig and use port 8001.
)

echo   Directory :  %cd%
echo   Keep this window open while using Kindle. Press Ctrl+C to stop.
echo ========================================================
echo.

where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server 8001 --bind 0.0.0.0
  goto :end
)

where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server 8001 --bind 0.0.0.0
  goto :end
)

echo [ERROR] Python not found in PATH.
:end
pause
