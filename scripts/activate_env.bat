@echo off
REM ============================================================================
REM Experian Kiosk - Activate Virtual Environment
REM ============================================================================
REM This script activates the Python virtual environment
REM
REM Usage: Run this before starting development
REM ============================================================================

if not exist venv (
    echo.
    echo [ERROR] Virtual environment not found!
    echo Please run setup_environment.bat first
    echo.
    pause
    exit /b 1
)

echo Activating virtual environment...
call venv\Scripts\activate.bat

echo.
echo Virtual environment activated!
echo You can now use Python and installed packages.
echo.
echo Quick commands:
echo   - cd backend
echo   - python db.py          (Test database connection)
echo   - python app.py         (Start the application)
echo   - deactivate            (Deactivate virtual environment)
echo.
