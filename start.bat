@echo off
title TravelSense AI Platform Launcher
color 0B
echo ====================================================================
echo                 TRAVELSENSE AI FULL-STACK PLATFORM
echo     GNN Travel Recommendation & Adaptive Itinerary System
echo ====================================================================
echo.

cd /d "%~dp0"

:: 1. Define Python 3.13 Path
set "PY_BIN=C:\Users\abhia\AppData\Local\Programs\Python\Python313\python.exe"
if not exist "%PY_BIN%" (
    if exist "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" (
        set "PY_BIN=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
    ) else (
        set "PY_BIN=python"
    )
)

echo [1/3] Python Engine: %PY_BIN%

:: 2. Launch FastAPI Backend in a separate window
echo [2/3] Launching Python FastAPI Backend on http://127.0.0.1:8000 ...
start "TravelSense Backend API" cmd /c "title TravelSense Backend Server && \"%PY_BIN%\" -m uvicorn main:app --app-dir \"%~dp0backend\" --host 127.0.0.1 --port 8000"

:: Wait 2 seconds for server to initialize
timeout /t 2 /nobreak >nul

:: 3. Launch Web Browser
echo [3/3] Opening TravelSense in your default browser...
start http://localhost:5173

:: 4. Start Vite Frontend Server
echo.
echo ====================================================================
echo  Vite Web Server running on: http://localhost:5173
echo  FastAPI REST API running on: http://127.0.0.1:8000/docs
echo.
echo  Keep this terminal open while using the application.
echo  To shut down, close this window or press Ctrl+C.
echo ====================================================================
echo.

call npx.cmd vite --port 5173 --host

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Vite server encountered an issue.
    echo Trying fallback dev script...
    call npm.cmd run dev
)

pause
