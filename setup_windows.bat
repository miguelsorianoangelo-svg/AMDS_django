@echo off
setlocal
cd /d "%~dp0"
echo ==============================================
echo  AMDS - First-time Windows setup
echo ==============================================

where py >nul 2>nul
if errorlevel 1 (
    echo Python launcher 'py' was not found. Install Python and enable its PATH option.
    goto error
)

if not exist ".venv\Scripts\python.exe" (
    py -m venv .venv
    if errorlevel 1 goto error
)
call ".venv\Scripts\activate.bat"
python -m pip install --upgrade pip
if errorlevel 1 goto error
pip install -r requirements.txt
if errorlevel 1 goto error

if not exist ".env" (
    python configure_database.py
    if errorlevel 1 goto error
) else (
    findstr /C:"PUT_YOUR_POSTGRES_PASSWORD_HERE" .env >nul
    if not errorlevel 1 (
        python configure_database.py
        if errorlevel 1 goto error
    )
)

echo.
echo Checking Django configuration and applying student database migrations...
cd student_information_system
python manage.py check
if errorlevel 1 goto error
python manage.py migrate --database=default
if errorlevel 1 goto error

echo.
echo Applying teacher database migrations...
python manage.py migrate --database=teachers
if errorlevel 1 goto error

echo.
echo ==============================================
echo  AMDS setup completed successfully!
echo  Run run_windows.bat to start the system.
echo ==============================================
pause
exit /b 0

:error
echo.
echo Setup stopped because a command failed. Read the error above.
pause
exit /b 1
