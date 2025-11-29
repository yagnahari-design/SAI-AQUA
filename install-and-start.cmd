@echo off
REM This uses CMD instead of PowerShell to avoid execution policy issues
echo ========================================
echo Installing Dependencies...
echo This may take 2-5 minutes, please wait...
echo ========================================
echo.

call "C:\Program Files\nodejs\npm.cmd" install

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Installation failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Dependencies Installed Successfully!
echo ========================================
echo.

echo Generating Prisma client...
call "C:\Program Files\nodejs\npm.cmd" run db:generate
echo.

echo ========================================
echo Next Steps:
echo ========================================
echo.
echo 1. Set up your database:
echo    - Get free database from: https://supabase.com
echo    - Copy connection string
echo    - Update DATABASE_URL in .env file
echo.
echo 2. Then run: setup-database.cmd
echo.
echo Or run: start-dev-server.cmd (if database is ready)
echo.
pause

