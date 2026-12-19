
@echo off
title NolanDash17 GitHub Setup
color 0B

echo =====================================
echo       NolanDash17 Repo Creator
echo =====================================
echo.

where git >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not installed!
    echo Download Git from https://git-scm.com/
    pause
    exit /b 1
)

set /p REPO=Repository name [NolanDash17]:
if "%REPO%"=="" set REPO=NolanDash17

echo.
echo Opening GitHub repository creation page...
start "" "https://github.com/new"

echo.
echo 1. Create a repository named: %REPO%
echo 2. Do NOT add a README, license, or gitignore.
echo 3. Click Create repository.
echo.
set /p URL=Paste your new repository HTTPS URL:

if not exist .git git init
git add .
git commit -m "Initial NolanDash17 build"

git branch -M main
git remote remove origin 2>nul
git remote add origin "%URL%"

echo.
echo Uploading project...
git push -u origin main

if errorlevel 1 (
    echo.
    echo Upload failed. Check your GitHub login and URL.
    pause
    exit /b 1
)

echo.
echo SUCCESS! NolanDash17 uploaded!
start "" "%URL%"
pause
