@echo off
title CLICK Management System
color 0b
echo [1/3] Closing old sessions...
taskkill /f /im node.exe >nul 2>&1

cd /d "%~dp0"

echo [2/3] Starting CLICK Engine (Fast Production Mode)...
:: Yahan hum dev nahi, start use karenge kyunke build ho chuka hai
start /min cmd /c "npm run start"

echo [3/3] Warming up the dashboard...
:: Production mode thora jaldi ready ho jata hai
timeout /t 5 >nul

echo Launching Chrome...
start chrome --app=http://localhost:3000 --start-maximized
exit