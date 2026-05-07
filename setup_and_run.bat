@echo off
title WorkSure – Setup & Launch
color 0A

echo.
echo  ============================================
echo   WorkSure Django Project – Auto Setup
echo  ============================================
echo.

:: ── Step 1: Create virtual environment ──────────────────────────────────────
echo [1/5] Creating virtual environment...
python -m venv venv
if errorlevel 1 (
    echo ERROR: Python not found. Install Python from https://python.org
    pause
    exit /b 1
)
echo       Done.

:: ── Step 2: Activate venv ───────────────────────────────────────────────────
echo [2/5] Activating virtual environment...
call venv\Scripts\activate.bat

:: ── Step 3: Install Django ───────────────────────────────────────────────────
echo [3/5] Installing Django (requires internet)...
pip install django --quiet
if errorlevel 1 (
    echo ERROR: pip install failed. Check your internet connection.
    pause
    exit /b 1
)
echo       Django installed.

:: ── Step 4: Run migrations ───────────────────────────────────────────────────
echo [4/5] Running database migrations...
python manage.py migrate --run-syncdb
echo       Database ready.

:: ── Step 5: Seed demo data ───────────────────────────────────────────────────
echo [5/5] Loading demo workers and accounts...
python manage.py seed_data
echo.

:: ── Launch server ────────────────────────────────────────────────────────────
echo  ============================================
echo   Server starting at http://127.0.0.1:8000
echo  ============================================
echo.
echo   Demo accounts:
echo   Customer : anjali@worksure.in  / customer123
echo   Worker   : rajesh@worksure.in  / worker123
echo   Admin    : http://127.0.0.1:8000/admin  (admin / admin123)
echo.
echo   Press Ctrl+C to stop the server.
echo.

start http://127.0.0.1:8000
python manage.py runserver

pause
