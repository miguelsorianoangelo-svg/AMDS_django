@echo off
cd /d "%~dp0"
where git >nul 2>nul
if errorlevel 1 (
  echo Git was not found. Install Git for Windows first.
  pause
  exit /b 1
)
set /p REPO_URL=Paste your empty GitHub repository URL: 
if "%REPO_URL%"=="" exit /b 1
git init
git add .
git commit -m "Initial AMDS Django project with PostgreSQL and dark purple UI"
git branch -M main
git remote add origin "%REPO_URL%"
git push -u origin main
pause
