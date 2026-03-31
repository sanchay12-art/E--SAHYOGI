@echo off
chcp 65001 >nul
cls
echo ======================================
echo eSahyogi - Quick Fix Script
echo ======================================
echo.
echo This script will fix common issues:
echo 1. Character encoding problems
echo 2. Database connection issues
echo 3. Missing migrations
echo 4. Package installation issues
echo.
pause

cd /d "%~dp0backend"

if not exist venv (
    echo [ERROR] Virtual environment not found!
    echo Please run SETUP_EASY.bat first.
    pause
    exit /b 1
)

call venv\Scripts\activate.bat

echo.
echo [1/4] Checking Python packages...
pip install --upgrade pip >nul 2>&1
pip install -r requirements.txt --force-reinstall
echo ✓ Packages reinstalled

echo.
echo [2/4] Fixing database migrations...
python manage.py makemigrations
python manage.py migrate
echo ✓ Database updated

echo.
echo [3/4] Clearing cache files...
del /s /q __pycache__ >nul 2>&1
del /s /q *.pyc >nul 2>&1
echo ✓ Cache cleared

echo.
echo [4/4] Testing database connection...
python -c "import django; import os; os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'esahyogi.settings'); django.setup(); from django.db import connection; connection.ensure_connection(); print('✓ Database connection OK')"

echo.
echo ======================================
echo Fix Complete!
echo ======================================
echo.
echo Now try running: start.bat
echo.
pause
