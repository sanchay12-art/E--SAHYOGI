@echo off
chcp 65001 >nul
echo ======================================
echo eSahyogi - Complete Setup Script
echo ======================================
echo.

:: Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed!
    echo Please install Python 3.8+ from https://www.python.org/
    pause
    exit /b 1
)

echo [1/5] Checking Python installation...
python --version
echo.

:: Create virtual environment if not exists or is broken
cd /d "%~dp0backend"
set "CREATE_VENV=0"
if not exist venv\Scripts\python.exe (
    set "CREATE_VENV=1"
) else (
    venv\Scripts\python.exe --version >nul 2>&1
    if errorlevel 1 set "CREATE_VENV=1"
)

if "%CREATE_VENV%"=="1" (
    if exist venv (
        echo [2/5] Existing virtual environment is invalid. Recreating...
        rmdir /s /q venv
    ) else (
        echo [2/5] Creating virtual environment...
    )
    python -m venv venv
    echo Virtual environment created.
) else (
    echo [2/5] Virtual environment already exists.
)
echo.

:: Activate virtual environment and install packages
echo [3/5] Installing required packages...
call venv\Scripts\activate.bat
pip install --upgrade pip >nul 2>&1
pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo [ERROR] Failed to install packages!
    echo Make sure you have installed:
    echo 1. Python 3.8 or higher
    echo 2. Visual C++ Build Tools (for mysqlclient)
    echo    Download from: https://visualstudio.microsoft.com/visual-cpp-build-tools/
    echo.
    pause
    exit /b 1
)
echo Packages installed successfully.
echo.

if not exist .env if exist .env.example copy .env.example .env >nul

:: Check selected database engine
echo [4/5] Checking database configuration...
set "DB_ENGINE="
for /f "usebackq tokens=1,* delims==" %%a in (".env") do (
    if /i "%%a"=="DB_ENGINE" set "DB_ENGINE=%%b"
)
if not defined DB_ENGINE set "DB_ENGINE=sqlite"

if /i "%DB_ENGINE%"=="mysql" (
    python -c "import os; from dotenv import load_dotenv; load_dotenv('.env'); import pymysql; pymysql.connect(host=os.getenv('MYSQL_HOST','localhost'), user=os.getenv('MYSQL_USER','root'), password=os.getenv('MYSQL_PASSWORD',''), database=os.getenv('MYSQL_DATABASE','esahyogi'), port=int(os.getenv('MYSQL_PORT',3306)))" 2>nul
    if errorlevel 1 (
        echo [WARNING] Cannot connect to MySQL!
        echo Please make sure:
        echo 1. MySQL is installed and running
        echo 2. backend\.env me credentials sahi hain
        echo 3. Database create ki gayi hai
        echo.
        echo Do you want to continue anyway? (Y/N)
        set /p continue=
        if /i not "%continue%"=="Y" exit /b 1
    )
) else (
    echo Using SQLite local database: backend\db.sqlite3
)
echo.

:: Run migrations
echo [5/5] Setting up database...
python manage.py migrate
if errorlevel 1 (
    echo.
    echo [ERROR] Database migration failed!
    echo Please check selected database settings in backend\.env.
    pause
    exit /b 1
)

:: Seed data
echo.
echo Seeding initial data...
python manage.py seed 2>nul
echo.

echo ======================================
echo Setup Complete! 
echo ======================================
echo.
echo Your website is ready to use!
echo Active database engine: %DB_ENGINE%
echo.
echo To start the server, run: START.bat
echo Or manually: cd backend && venv\Scripts\activate && python manage.py runserver 8000
echo.
echo Then open: http://127.0.0.1:8000
echo.
pause
