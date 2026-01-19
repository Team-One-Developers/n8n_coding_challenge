@echo off
REM Setup script for Windows
REM This script prepares the sample dataset

echo ============================================================
echo n8n Challenge - Dataset Preparation (Windows)
echo ============================================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.8+ from https://www.python.org/downloads/
    pause
    exit /b 1
)

echo [1/4] Creating virtual environment...
python -m venv venv
if errorlevel 1 (
    echo ERROR: Failed to create virtual environment
    pause
    exit /b 1
)
echo Virtual environment created successfully

echo.
echo [2/4] Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ERROR: Failed to activate virtual environment
    pause
    exit /b 1
)

echo.
echo [3/4] Installing dependencies...
pip install -q -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo Dependencies installed successfully

echo.
echo [4/4] Running dataset preparation script...
python prepare_dataset.py
if errorlevel 1 (
    echo ERROR: Dataset preparation failed
    echo.
    echo NOTE: If you see errors, you can skip this step.
    echo Sample data is already provided in ..\data\sample_emails.json
    pause
    exit /b 1
)

echo.
echo ============================================================
echo Setup completed successfully!
echo ============================================================
echo.
echo Sample data is ready in ..\data\sample_emails.json
echo You can now start the challenge with: docker-compose up -d
echo.
pause
