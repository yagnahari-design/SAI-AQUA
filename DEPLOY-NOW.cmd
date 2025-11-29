@echo off
title Deploy Sai Aqua Website Online
color 0B
echo.
echo ========================================
echo   DEPLOYING SAI AQUA WEBSITE ONLINE
echo ========================================
echo.
echo This will make your website accessible
echo to everyone on the internet!
echo.
echo Step 1: Installing Vercel CLI...
echo.

set "PATH=%PATH%;C:\Program Files\nodejs"

REM Install Vercel CLI
call "C:\Program Files\nodejs\npm.cmd" install -g vercel
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to install Vercel CLI
    echo.
    echo Please try manual deployment:
    echo 1. Go to https://vercel.com
    echo 2. Sign up with GitHub
    echo 3. Click "Add New Project"
    echo 4. Import your repository
    echo.
    pause
    exit /b 1
)

echo.
echo Step 2: Starting deployment...
echo.
echo IMPORTANT: 
echo - A browser window will open
echo - Login to Vercel with GitHub
echo - Follow the prompts
echo.
pause

echo.
echo Deploying now...
echo.
call vercel --prod

echo.
echo ========================================
echo   DEPLOYMENT COMPLETE!
echo ========================================
echo.
echo Your website URL is shown above!
echo.
echo It will look like:
echo   https://sai-aqua-website.vercel.app
echo.
pause

