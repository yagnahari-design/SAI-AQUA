@echo off
echo ========================================
echo Deploying Sai Aqua Website to Vercel
echo ========================================
echo.

set "PATH=%PATH%;C:\Program Files\nodejs"

REM Check if Vercel CLI is installed
where vercel >nul 2>&1
if %errorlevel% neq 0 (
    echo Installing Vercel CLI...
    call "C:\Program Files\nodejs\npm.cmd" install -g vercel
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install Vercel CLI
        echo.
        echo Please install manually:
        echo   npm install -g vercel
        pause
        exit /b 1
    )
)

echo.
echo Vercel CLI is ready!
echo.
echo This will:
echo 1. Open Vercel login in your browser
echo 2. Ask you to link/create project
echo 3. Deploy your website
echo.
echo IMPORTANT: Make sure you have:
echo - A production database (Supabase/Railway)
echo - Updated DATABASE_URL in Vercel dashboard
echo.
pause

echo.
echo Starting deployment...
echo.
call vercel

echo.
echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Your website URL will be shown above.
echo.
pause

