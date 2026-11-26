@echo off
title Push Project to GitHub
color 1F
echo ============================================================
echo           PUSH OUTR PROJECT TO YOUR GITHUB ACCOUNT
echo ============================================================
echo.
echo Make sure you have created an empty repository on GitHub:
echo https://github.com/new
echo.

cd /d "C:\Users\ASUS\Desktop\PPD_LAb"

:: Prompt user for their GitHub repo URL
set /p REPO_URL="Enter your GitHub Repository URL: "

if "%REPO_URL%"=="" (
    echo [ERROR] No URL entered. Exiting...
    pause
    exit /b
)

echo.
echo [*] Adding remote origin...
git remote remove origin >nul 2>&1
git remote add origin %REPO_URL%

echo [*] Pushing main branch to GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ============================================================
    echo [SUCCESS] Your repository has been published to GitHub!
    echo ============================================================
) else (
    echo.
    echo [NOTE] If prompted for credentials, please sign in via browser or token.
)

echo.
pause
