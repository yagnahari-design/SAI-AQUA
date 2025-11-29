@echo off
title Sai Aqua Website Server
echo ========================================
echo Starting Sai Aqua Website
echo ========================================
echo.

REM Add Node.js to PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

REM Check if database needs setup
if not exist "prisma\dev.db" (
    echo Database not found. Setting up now...
    echo.
    call "C:\Program Files\nodejs\npm.cmd" run db:generate
    call "C:\Program Files\nodejs\npm.cmd" run db:push
    call "C:\Program Files\nodejs\npm.cmd" run db:seed
    echo.
    echo Database setup complete!
    echo.
)

echo Website will be available at:
echo   http://localhost:3000
echo.
echo Default admin login:
echo   Email: admin@saiaqua.com
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

call "C:\Program Files\nodejs\npm.cmd" run dev

