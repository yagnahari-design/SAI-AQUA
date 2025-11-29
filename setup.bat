@echo off
echo ========================================
echo Sai Aqua Website Setup
echo ========================================
echo.

echo Checking for Node.js...
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed!
    echo.
    echo Please install Node.js first:
    echo 1. Go to https://nodejs.org/
    echo 2. Download and install the LTS version
    echo 3. Restart your computer
    echo 4. Run this script again
    pause
    exit /b 1
)

echo Node.js found!
node --version
npm --version
echo.

echo Step 1: Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo Dependencies installed successfully!
echo.

echo Step 2: Generating Prisma client...
call npm run db:generate
if %errorlevel% neq 0 (
    echo WARNING: Prisma generation failed. Make sure DATABASE_URL is set in .env file
)
echo.

echo Step 3: Setting up database...
echo NOTE: Make sure you have:
echo - A PostgreSQL database (use Supabase for free: https://supabase.com)
echo - DATABASE_URL set correctly in .env file
echo.
set /p continue="Have you set up your database and .env file? (y/n): "
if /i not "%continue%"=="y" (
    echo.
    echo Please set up your database first, then run:
    echo   npm run db:push
    echo   npm run db:seed
    echo.
    pause
    exit /b 0
)

call npm run db:push
if %errorlevel% neq 0 (
    echo WARNING: Database push failed. Check your DATABASE_URL in .env file
    pause
    exit /b 1
)

call npm run db:seed
if %errorlevel% neq 0 (
    echo WARNING: Database seeding failed
)
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo To start the website, run:
echo   npm run dev
echo.
echo Then open: http://localhost:3000
echo.
echo Default admin login:
echo   Email: admin@saiaqua.com
echo   Password: admin123
echo.
pause

