@echo off
echo ========================================
echo Setting Up Database...
echo ========================================
echo.

echo Pushing database schema...
call "C:\Program Files\nodejs\npm.cmd" run db:push

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Database setup failed!
    echo Make sure:
    echo 1. DATABASE_URL is set correctly in .env file
    echo 2. Your database is accessible
    echo.
    pause
    exit /b 1
)

echo.
echo Seeding database with sample data...
call "C:\Program Files\nodejs\npm.cmd" run db:seed

echo.
echo ========================================
echo Database Setup Complete!
echo ========================================
echo.
echo Default admin login:
echo   Email: admin@saiaqua.com
echo   Password: admin123
echo.
pause

