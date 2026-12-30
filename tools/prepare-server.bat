@echo off
title Create SMP Server Pack Builder
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0prepare-server.ps1"
if errorlevel 1 (
  echo.
  echo Setup failed. Copy the error text or take a screenshot and send it.
) else (
  echo.
  echo Setup completed. Open the CreateSMP-Server-Pack folder.
)
pause
