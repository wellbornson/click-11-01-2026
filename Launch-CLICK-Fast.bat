@echo off
title CLICK Management System - Final Stable
color 0b
cd /d "%~dp0"

echo [1/4] Closing old sessions...
taskkill /f /im node.exe >nul 2>&1

:: Agar build missing hai toh khud banaye
if not exist ".next" (
    echo [2/4] First time setup: Optimizing system...
    call npm run build
)

echo [3/4] Starting Server...
:: Yahan hum 'start' use karenge kyunke build ho chuka hai
start /min cmd /c "npm run start"

echo [4/4] Warming up the engine (10 seconds)...
timeout /t 10 >nul

echo Launching Dashboard...
start chrome --app=http://localhost:3000 --start-maximized
exit