@echo off
rem MAY 1: lay ket qua test tu Git va in cac chu ky test moi nhat.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\Get-Test-Results.ps1" %*
pause
