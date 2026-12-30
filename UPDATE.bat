@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Action Update %*
set "wildlifeExit=%errorlevel%"
pause
exit /b %wildlifeExit%
