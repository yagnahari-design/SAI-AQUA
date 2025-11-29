@echo off
echo ========================================
echo Sai Aqua Website Setup
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Node.js is not found in PATH!
    echo.
    echo Please do ONE of the following:
    echo 1. Close this window and open a NEW terminal/PowerShell window
    echo 2. Restart your computer (recommended after installing Node.js)
    echo 3. Check if Node.js was installed correctly
    echo.
    pause
    exit /b 1
)

echo Node.js found!
node --version
npm --version
echo.

REM Check if node_modules exists
if not exist "node_modules" (
    echo Step 1: Installing dependencies (this may take a few minutes)...
    call npm install
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
    echo Dependencies installed successfully!
    echo.
) else (
    echo Dependencies already installed. Skipping...
    echo.
)

REM Check if Prisma client is generated
if not exist "node_modules\.prisma" (
    echo Step 2: Generating Prisma client...
    call npm run db:generate
    if %errorlevel% neq 0 (
        echo WARNING: Prisma generation had issues. Continuing anyway...
    )
    echo.
)

echo Step 3: Database Setup
echo.
echo IMPORTANT: You need a PostgreSQL database!
echo.
echo Quick setup options:
echo 1. Use Supabase (FREE): https://supabase.com
echo    - Sign up, create project, copy connection string
echo    - Update DATABASE_URL in .env file
echo.
echo 2. Or use local PostgreSQL if you have it installed
echo.
set /p hasdb="Have you set up your database and updated .env file? (y/n): "
if /i not "%hasdb%"=="y" (
    echo.
    echo Please set up your database first:
    echo 1. Get free database from https://supabase.com
    echo 2. Copy the connection string
    echo 3. Open .env file and update DATABASE_URL
    echo 4. Run this script again
    echo.
    pause
    exit /b 0
)

echo.
echo Setting up database tables...
call npm run db:push
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Database setup failed!
    echo Check your DATABASE_URL in .env file
    echo Make sure your database is accessible
    echo.
    pause
    exit /b 1
)

echo.
echo Adding sample data...
call npm run db:seed
if %errorlevel% neq 0 (
    echo WARNING: Seeding had issues, but continuing...
)
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Starting the website...
echo.
echo The website will open at: http://localhost:3000
echo.
echo Default admin login:
echo   Email: admin@saiaqua.com
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

call npm run dev

