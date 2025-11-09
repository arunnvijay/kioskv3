@echo off
REM ============================================================================
REM Experian Kiosk - Run Application
REM ============================================================================
REM This script starts the Experian Kiosk application
REM
REM Prerequisites:
REM - setup_environment.bat must be run first
REM - PostgreSQL must be running
REM - .env file must be configured
REM
REM Usage: Double-click this file or run from command prompt
REM ============================================================================

setlocal enabledelayedexpansion

echo.
echo ============================================================================
echo   EXPERIAN KIOSK - Starting Application
echo ============================================================================
echo.

REM Check if virtual environment exists
if not exist venv (
    echo [ERROR] Virtual environment not found!
    echo.
    echo Please run setup_environment.bat first to set up the environment.
    echo.
    pause
    exit /b 1
)

REM Activate virtual environment
echo [1/4] Activating virtual environment...
call venv\Scripts\activate.bat
echo [OK] Virtual environment activated

REM Check if .env file exists
echo.
echo [2/4] Checking configuration...
if not exist .env (
    echo [WARNING] .env file not found!
    echo Please create .env with your database credentials.
    echo You can copy from .env.example if available.
    echo.
    pause
    exit /b 1
)
echo [OK] Configuration file found

REM Test database connection
echo.
echo [3/4] Testing database connection...
cd backend
python -c "from db import test_database_connection; print(test_database_connection())" >nul 2>&1
if errorlevel 1 (
    echo [WARNING] Could not connect to database
    echo Make sure:
    echo   - PostgreSQL is running
    echo   - .env has correct database credentials
    echo   - Database 'experian_kiosk' exists
    echo.
    echo Attempting to continue anyway...
) else (
    echo [OK] Database connection successful
)
cd ..

REM Start the application
echo.
echo [4/4] Starting Experian Kiosk...
echo.
echo ============================================================================
echo   APPLICATION RUNNING
echo ============================================================================
echo.
echo Access the kiosk at: http://localhost:5000
echo.
echo Default credentials (for testing):
echo   Username: admin
echo   Password: admin
echo.
echo Press Ctrl+C to stop the application
echo.
echo ============================================================================
echo.

REM Start the Flask/FastAPI app
python backend/app.py

REM If app crashes, show error
if errorlevel 1 (
    echo.
    echo [ERROR] Application crashed!
    echo.
    echo Check the error messages above
    echo.
    pause
)
