@echo off
echo ========================================
echo   Eswar Portfolio - GitHub Deployment
echo ========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not installed!
    echo Please install Git from: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo Step 1: Initializing Git repository...
git init
if errorlevel 1 (
    echo ERROR: Failed to initialize git repository
    pause
    exit /b 1
)

echo.
echo Step 2: Adding files to git...
git add .
if errorlevel 1 (
    echo ERROR: Failed to add files
    pause
    exit /b 1
)

echo.
echo Step 3: Creating initial commit...
git commit -m "Initial commit - Premium portfolio website"
if errorlevel 1 (
    echo ERROR: Failed to create commit
    pause
    exit /b 1
)

echo.
echo Step 4: Renaming branch to 'main'...
git branch -M main
if errorlevel 1 (
    echo ERROR: Failed to rename branch
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Go to https://github.com/new
echo 2. Create a new repository named: eswar-portfolio
echo 3. Copy the repository URL (e.g., https://github.com/YOUR-USERNAME/eswar-portfolio.git)
echo 4. Run these commands:
echo.
echo    git remote add origin YOUR-REPOSITORY-URL
echo    git push -u origin main
echo.
echo 5. Enable GitHub Pages in repository Settings
echo.
pause
