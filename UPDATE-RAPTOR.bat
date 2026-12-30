@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Action Update -Package "%~dp0." %*
set "updateStatus=%errorlevel%"
pause
exit /b %updateStatus%
