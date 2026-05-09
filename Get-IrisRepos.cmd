@echo off
REM Double-click to download Iris helper repos into Documents\lab.
title Get Iris Repos
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Get-IrisRepos.ps1"
echo.
pause
