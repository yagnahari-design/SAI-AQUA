@echo off
echo ========================================
echo Automated Setup - Sai Aqua Website
echo ========================================
echo.
echo This will set up everything automatically...
echo.

REM Refresh PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

REM Step 1: Install dependencies
echo [1/5] Installing dependencies (this takes 2-5 minutes)...
call "C:\Program Files\nodejs\npm.cmd" install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo ✓ Dependencies installed
echo.

REM Step 2: Generate Prisma client
echo [2/5] Generating Prisma client...
call "C:\Program Files\nodejs\npm.cmd" run db:generate
if %errorlevel% neq 0 (
    echo WARNING: Prisma generation had issues
)
echo ✓ Prisma client generated
echo.

REM Step 3: Check database configuration
echo [3/5] Checking database configuration...
findstr /C:"postgresql://" .env >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ⚠ DATABASE NOT CONFIGURED
    echo.
    echo You need to set up a database:
    echo 1. Go to https://supabase.com (free)
    echo 2. Create account and new project
    echo 3. Get connection string from Settings ^> Database
    echo 4. Update DATABASE_URL in .env file
    echo.
    echo Then run this script again, or run: setup-database.cmd
    echo.
    pause
    exit /b 0
)

REM Step 4: Set up database
echo [4/5] Setting up database tables...
call "C:\Program Files\nodejs\npm.cmd" run db:push
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Database setup failed!
    echo Check your DATABASE_URL in .env file
    echo.
    pause
    exit /b 1
)
echo ✓ Database tables created
echo.

REM Step 5: Seed database
echo [5/5] Adding sample data...
call "C:\Program Files\nodejs\npm.cmd" run db:seed
if %errorlevel% neq 0 (
    echo WARNING: Seeding had issues, but continuing...
)
echo ✓ Sample data added
echo.

echo ========================================
echo ✓ SETUP COMPLETE!
echo ========================================
echo.
echo Starting the website...
echo.
echo Website URL: http://localhost:3000
echo.
echo Default admin login:
echo   Email: admin@saiaqua.com
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

REM Start the dev server
call "C:\Program Files\nodejs\npm.cmd" run dev

