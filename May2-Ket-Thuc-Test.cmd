@echo off
rem MAY 2: nhap ket qua checklist, day log va ket qua test len Git.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\Finish-Test-Cycle.ps1" %*
pause
