@echo off
setlocal
cd /d "%~dp0"
title CareerPath AI - Setup and Launch

echo ==========================================
echo          CAREERPATH AI
echo ==========================================
echo.

where py >nul 2>nul
if %errorlevel%==0 (
    set "PY=py"
) else (
    where python >nul 2>nul
    if errorlevel 1 (
        echo ERROR: Python was not found.
        echo Install Python 3.11 or newer from https://www.python.org/downloads/
        echo During installation, tick "Add Python to PATH".
        pause
        exit /b 1
    )
    set "PY=python"
)

if not exist ".venv\Scripts\python.exe" (
    echo [1/4] Creating a fresh virtual environment...
    %PY% -m venv .venv
    if errorlevel 1 goto :error
) else (
    echo [1/4] Using this computer's existing virtual environment...
)

echo.
echo [2/4] Updating pip...
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto :error

echo.
echo [3/4] Installing project libraries...
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto :error

if not exist ".env" (
    echo.
    echo Creating local settings file...
    copy /y ".env.example" ".env" >nul
)

echo.
echo [4/4] Starting CareerPath AI...
echo Browser address: http://127.0.0.1:5000
echo Keep this window open while using the website.
echo Press CTRL+C to stop the server.
echo.
start "" http://127.0.0.1:5000
".venv\Scripts\python.exe" run.py
if errorlevel 1 goto :error
exit /b 0

:error
echo.
echo SETUP OR STARTUP FAILED.
echo Check the error message above. Confirm internet access and Python installation.
echo If installation failed, try again after installing Python 3.11+.
pause
exit /b 1
