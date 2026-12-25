
@echo off
title Korean Film AI Studio

cd /d "%~dp0"

echo ========================================
echo       KOREAN FILM AI STUDIO
echo ========================================
echo.

if not exist "venv\Scripts\python.exe" (
    echo ERROR: Python virtual environment not found.
    echo Please check the venv folder.
    pause
    exit /b 1
)

echo Activating virtual environment...
call "venv\Scripts\activate.bat"

echo.
echo Starting Korean Film AI Studio...
echo.

python generate.py

if errorlevel 1 (
    echo.
    echo ERROR: Application stopped unexpectedly.
    pause
)
