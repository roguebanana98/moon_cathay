@echo off
start "Aulorian Test Watcher" powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0tools\Watch-Aulorian-Test.ps1"
