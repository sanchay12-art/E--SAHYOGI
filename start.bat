@echo off
chcp 65001 >nul
cd /d "%~dp0backend"

echo ======================================
echo eSahyogi - Starting Server
echo ======================================
echo.

set "PYTHON_CMD=python"
if exist venv\Scripts\python.exe (
    venv\Scripts\python.exe --version >nul 2>&1
    if not errorlevel 1 (
        set "PYTHON_CMD=venv\Scripts\python.exe"
    ) else (
        echo [WARNING] Existing virtual environment is broken. Falling back to system Python.
    )
)

echo Starting Django server...
echo Website will open at: http://127.0.0.1:8000
echo.
echo Press Ctrl+C to stop the server
echo ======================================
echo.

%PYTHON_CMD% manage.py runserver 8000
pause
