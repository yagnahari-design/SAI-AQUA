@echo off
title Sai Aqua Website Server
color 0A
echo.
echo ========================================
echo    SAI AQUA WEBSITE - STARTING
echo ========================================
echo.

REM Add Node.js to PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

REM Check if .env exists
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
)

REM Check if database exists
if not exist "prisma\dev.db" (
    echo.
    echo Setting up database (first time only)...
    echo.
    
    echo [1/3] Generating Prisma client...
    call "C:\Program Files\nodejs\npm.cmd" run db:generate
    if %errorlevel% neq 0 (
        echo ERROR: Failed to generate Prisma client
        pause
        exit /b 1
    )
    
    echo [2/3] Creating database tables...
    call "C:\Program Files\nodejs\npm.cmd" run db:push
    if %errorlevel% neq 0 (
        echo ERROR: Failed to create database
        pause
        exit /b 1
    )
    
    echo [3/3] Adding sample products...
    call "C:\Program Files\nodejs\npm.cmd" run db:seed
    echo.
    echo Database setup complete!
    echo.
) else (
    echo Database already set up. Skipping...
    echo.
)

echo ========================================
echo   STARTING WEBSITE SERVER
echo ========================================
echo.
echo Your website will be available at:
echo.
echo    http://localhost:3000
echo.
echo Default admin login:
echo    Email: admin@saiaqua.com
echo    Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

REM Start the server
call "C:\Program Files\nodejs\npm.cmd" run dev

