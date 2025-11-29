@echo off
echo ========================================
echo Completing Sai Aqua Website Setup
echo ========================================
echo.

REM Refresh PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

REM Step 1: Create .env file if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    (
        echo DATABASE_URL="file:./dev.db"
        echo NEXTAUTH_URL="http://localhost:3000"
        echo NEXTAUTH_SECRET="sai-aqua-dev-secret-key-12345"
        echo NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=""
        echo STRIPE_SECRET_KEY=""
        echo STRIPE_WEBHOOK_SECRET=""
    ) > .env
    echo .env file created!
    echo.
)

REM Step 2: Install dependencies
if not exist "node_modules" (
    echo Installing dependencies (this takes 2-5 minutes)...
    call "C:\Program Files\nodejs\npm.cmd" install
    if %errorlevel% neq 0 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
    echo Dependencies installed!
    echo.
) else (
    echo Dependencies already installed.
    echo.
)

REM Step 3: Generate Prisma client
echo Generating Prisma client...
call "C:\Program Files\nodejs\npm.cmd" run db:generate
if %errorlevel% neq 0 (
    echo WARNING: Prisma generation had issues
)
echo.

REM Step 4: Set up database
echo Setting up database...
call "C:\Program Files\nodejs\npm.cmd" run db:push
if %errorlevel% neq 0 (
    echo ERROR: Database setup failed!
    pause
    exit /b 1
)
echo Database tables created!
echo.

REM Step 5: Seed database
echo Adding sample products and data...
call "C:\Program Files\nodejs\npm.cmd" run db:seed
if %errorlevel% neq 0 (
    echo WARNING: Seeding had issues, but continuing...
)
echo Sample data added!
echo.

echo ========================================
echo SETUP COMPLETE!
echo ========================================
echo.
echo Your website is ready!
echo.
echo To start the website, run:
echo   start-server.cmd
echo.
echo Or run: npm run dev
echo.
echo Website URL: http://localhost:3000
echo.
echo Default admin login:
echo   Email: admin@saiaqua.com
echo   Password: admin123
echo.
pause

