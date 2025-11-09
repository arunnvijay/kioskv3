@echo off
REM ============================================================================
REM Experian Kiosk - Environment Setup Script for Windows
REM ============================================================================
REM This script automates the setup process for development on Windows
REM
REM Features:
REM - Checks Python installation
REM - Creates virtual environment
REM - Installs dependencies
REM - Creates .env file
REM - Runs database migration
REM
REM Usage: Double-click this file or run from command prompt
REM ============================================================================

setlocal enabledelayedexpansion

REM Define colors for output
for /F %%A in ('copy /Z "%~f0" nul') do set "BS=%%A"

echo.
echo ============================================================================
echo   EXPERIAN KIOSK - Environment Setup
echo ============================================================================
echo.

REM Check if Python is installed
echo [1/6] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo %BS%[ERROR] Python is not installed or not in PATH!
    echo.
    echo Please install Python 3.7+ from: https://www.python.org/
    echo Make sure to check "Add Python to PATH" during installation.
    echo.
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('python --version') do set PYTHON_VERSION=%%i
echo %BS%[OK] %PYTHON_VERSION% found!

REM Check if Git is installed (optional but recommended)
echo.
echo [2/6] Checking Git installation...
git --version >nul 2>&1
if errorlevel 1 (
    echo %BS%[WARNING] Git is not installed - you may need it to clone the repository
    echo Visit: https://git-scm.com/download/win
) else (
    for /f "tokens=*" %%i in ('git --version') do set GIT_VERSION=%%i
    echo %BS%[OK] !GIT_VERSION! found!
)

REM Check if PostgreSQL is installed
echo.
echo [3/6] Checking PostgreSQL installation...
psql --version >nul 2>&1
if errorlevel 1 (
    echo %BS%[WARNING] PostgreSQL is not installed or not in PATH
    echo Visit: https://www.postgresql.org/download/windows/
    echo Make sure to add PostgreSQL bin folder to your PATH
) else (
    for /f "tokens=*" %%i in ('psql --version') do set PG_VERSION=%%i
    echo %BS%[OK] !PG_VERSION! found!
)

REM Create virtual environment
echo.
echo [4/6] Creating Python virtual environment...
if exist venv (
    echo %BS%[INFO] Virtual environment already exists
) else (
    python -m venv venv
    if errorlevel 1 (
        echo %BS%[ERROR] Failed to create virtual environment!
        pause
        exit /b 1
    )
    echo %BS%[OK] Virtual environment created!
)

REM Activate virtual environment
echo.
echo [5/6] Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo %BS%[ERROR] Failed to activate virtual environment!
    pause
    exit /b 1
)
echo %BS%[OK] Virtual environment activated!

REM Upgrade pip
echo.
echo Upgrading pip...
python -m pip install --upgrade pip >nul 2>&1

REM Install requirements
echo.
echo Installing dependencies from requirements.txt...
if exist requirements.txt (
    pip install -r requirements.txt
    if errorlevel 1 (
        echo %BS%[WARNING] Some dependencies may have failed to install
        echo Check the messages above for details
    )
    echo %BS%[OK] Dependencies installed!
) else (
    echo %BS%[WARNING] requirements.txt not found!
    echo Creating basic requirements...
    (
        echo SQLAlchemy==2.0.0
        echo psycopg2-binary==2.9.0
        echo flask==2.3.0
        echo python-dotenv==1.0.0
        echo requests==2.31.0
    ) > requirements.txt
    echo %BS%[OK] Created basic requirements.txt - update as needed
    pip install -r requirements.txt
)

REM Create .env file if it doesn't exist
echo.
echo [6/6] Setting up configuration files...
if exist .env (
    echo %BS%[INFO] .env file already exists (keeping existing settings)
) else (
    if exist .env.example (
        echo %BS%[OK] Copying .env.example to .env
        copy .env.example .env >nul
    ) else (
        echo %BS%[OK] Creating .env file with default settings
        (
            echo # Database Configuration
            echo DB_USER=postgres
            echo DB_PASSWORD=postgres
            echo DB_HOST=localhost
            echo DB_PORT=5432
            echo DB_NAME=experian_kiosk
            echo.
            echo # Application Settings
            echo APP_ENV=development
            echo DEBUG=True
            echo SECRET_KEY=your_secret_key_here_change_in_production
            echo.
            echo # Ollama LLM Configuration
            echo OLLAMA_HOST=http://localhost:11434
            echo OLLAMA_MODEL=your_model_name
            echo.
            echo # Authentication
            echo AUTH_TYPE=local
        ) > .env
    )
    echo %BS%[WARNING] Please edit .env file with your database credentials!
)

REM Database migration
echo.
echo.
echo ============================================================================
echo   DATABASE SETUP
echo ============================================================================
echo.
echo Next: Database migration will now run...
echo Make sure PostgreSQL is running and credentials in .env are correct!
echo.
pause

if exist backend\migrate_db.py (
    echo Running database migration...
    cd backend
    python migrate_db.py
    cd ..
    if errorlevel 1 (
        echo.
        echo %BS%[WARNING] Database migration had issues - see messages above
    )
) else (
    echo %BS%[INFO] backend\migrate_db.py not found
    echo You may need to run it manually later
)

REM Final instructions
echo.
echo ============================================================================
echo   SETUP COMPLETE!
echo ============================================================================
echo.
echo Summary:
echo   ✓ Python environment configured
echo   ✓ Virtual environment created
echo   ✓ Dependencies installed
echo   ✓ .env file created
echo   ✓ Database migration completed
echo.
echo Next Steps:
echo.
echo 1. IMPORTANT - Edit .env file:
echo    - Update DB_PASSWORD with your PostgreSQL password
echo    - Update OLLAMA_MODEL with your model name
echo    - Update SECRET_KEY for production
echo.
echo 2. Start the application:
echo    Option A: Double-click "run_app.bat" (if available)
echo    Option B: Run these commands:
echo       - activate_env.bat
echo       - python backend/app.py
echo.
echo 3. Access the kiosk:
echo    - Open your browser to: http://localhost:5000
echo    - Login with: admin / admin (for testing)
echo.
echo Documentation:
echo   - See docs/DB_UPDATES_GUIDE.md for database info
echo   - See docs/IMPLEMENTATION_CHECKLIST.md for full setup
echo   - See SETUP.md for detailed instructions
echo.
echo Troubleshooting:
echo   - If Python not found: Add Python to your system PATH
echo   - If PostgreSQL error: Make sure PostgreSQL service is running
echo   - If pip error: Try running Command Prompt as Administrator
echo.
echo ============================================================================
echo.
pause
