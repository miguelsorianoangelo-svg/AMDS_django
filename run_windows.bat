@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\activate.bat" (
    echo Please run setup_windows.bat first.
    pause
    exit /b 1
)
call ".venv\Scripts\activate.bat"
cd student_information_system
python manage.py runserver
