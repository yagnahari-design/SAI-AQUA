@echo off
title Deploying Sai Aqua Website to Vercel
color 0B
echo.
echo ========================================
echo   DEPLOYING TO VERCEL
echo ========================================
echo.
echo This will deploy your website online!
echo.
echo IMPORTANT: Make sure you're logged into Vercel
echo If not, it will ask you to login.
echo.
pause

echo.
echo Starting deployment...
echo.

REM Use the cmd version to avoid PowerShell execution policy issues
call "%USERPROFILE%\AppData\Roaming\npm\vercel.cmd" --prod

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
echo Copy and save this URL!
echo.
pause

