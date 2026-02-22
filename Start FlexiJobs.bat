@echo off
cd /d "%~dp0"
title FlexiJobs Launcher

echo ========================================
echo    FlexiJobs - Student Connect
echo ========================================
echo.

if not exist "node_modules" (
    echo Installing dependencies... Please wait.
    call npm install
    call npm install --prefix server
    call npm install --prefix client
    echo.
)

echo Starting servers...
start "FlexiJobs Server" cmd /k "npm run dev"

echo Waiting for website to load...
timeout /t 12 /nobreak > nul

echo Opening website in your browser...
start http://localhost:5173

echo.
echo ========================================
echo  Website opened: http://localhost:5173
echo ========================================
echo.
echo Keep the "FlexiJobs Server" window OPEN.
echo Close that window to stop the website.
echo.
pause
