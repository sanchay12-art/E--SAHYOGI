@echo off
chcp 65001 >nul
cls
echo ======================================
echo eSahyogi - Cleanup Script
echo ======================================
echo.
echo This will remove unnecessary files:
echo - Python cache files (__pycache__, *.pyc)
echo - Log files (*.log)
echo - Temporary files
echo.
echo WARNING: This is safe and won't delete your data!
echo.
pause

cd /d "%~dp0"

echo.
echo [1/3] Removing Python cache files...
for /d /r %%d in (__pycache__) do @if exist "%%d" rd /s /q "%%d"
del /s /q *.pyc >nul 2>&1
echo ✓ Cache files removed

echo.
echo [2/3] Removing log files...
del /s /q *.log >nul 2>&1
echo ✓ Log files removed

echo.
echo [3/3] Removing temporary files...
del /s /q *.tmp >nul 2>&1
del /s /q *~ >nul 2>&1
echo ✓ Temporary files removed

echo.
echo ======================================
echo Cleanup Complete!
echo ======================================
echo.
echo Your project is now cleaner and should run faster!
echo.
pause
