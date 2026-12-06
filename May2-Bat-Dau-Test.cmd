@echo off
rem MAY 2: lay Git moi, kiem pack Workshop, ghi bat dau chu ky test, bat watcher.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\Start-Test-Cycle.ps1" %*
pause
