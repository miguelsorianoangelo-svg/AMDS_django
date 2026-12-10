@echo off
setlocal
cd /d "%~dp0"
echo ==============================================
echo  AMDS - First-time Windows setup
 echo ==============================================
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
    copy ".env.example" ".env" >nul
    echo.
    echo A .env file has been created.
    echo Open it and replace PUT_YOUR_POSTGRES_PASSWORD_HERE with your PostgreSQL password.
    echo Do not send that password to anyone or upload .env to GitHub.
    pause
    exit /b 0
)
findstr /C:"PUT_YOUR_POSTGRES_PASSWORD_HERE" .env >nul
if not errorlevel 1 (
    echo Please edit .env and enter your PostgreSQL password first.
    pause
    exit /b 1
)
cd student_information_system
python manage.py check
if errorlevel 1 goto error
python manage.py migrate
if errorlevel 1 goto error
python manage.py migrate --database=teachers
if errorlevel 1 goto error
echo.
echo Database connection and migrations completed.
echo Run run_windows.bat to start AMDS.
pause
exit /b 0
:error
echo.
echo Setup stopped because a command failed. Read the error above.
pause
exit /b 1
