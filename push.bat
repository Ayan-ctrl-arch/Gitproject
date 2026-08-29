@echo off
title GitHub Project Push

echo ========================================
echo       Pushing Project to GitHub
echo ========================================
echo.

REM Initialize Git repository if needed
if not exist ".git" (
    echo [1/6] Initializing Git repository...
    git init
) else (
    echo [1/6] Git repository already initialized.
)

echo.
echo [2/6] Checking Git status...
git status

echo.
echo [3/6] Adding project files...
git add .

echo.
echo [4/6] Creating commit...
git commit -m "version"

echo.
echo [5/6] Setting branch to main...
git branch -M main

echo.
echo [6/6] Pushing to GitHub...
git remote get-url origin >nul 2>&1

if errorlevel 1 (
    echo Adding GitHub remote...
    git remote add origin https://github.com/Ayan-ctrl-arch/Gitproject.git
) else (
    echo GitHub remote already configured.
)

git push -u origin main

echo.
echo ========================================
echo              DONE
echo ========================================
pause