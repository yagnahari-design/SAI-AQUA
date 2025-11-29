@echo off
title Deploy Sai Aqua Website
color 0A
cls
echo.
echo ========================================
echo   DEPLOYING SAI AQUA WEBSITE
echo ========================================
echo.
echo This will:
echo 1. Deploy your website to Vercel
echo 2. Give you your online URL
echo.
echo IMPORTANT:
echo - Make sure you're logged into Vercel
echo - Answer 'Y' when asked to deploy
echo - Follow the prompts
echo.
echo Your website will be online in 2-3 minutes!
echo.
pause

echo.
echo Starting deployment...
echo.

call "%USERPROFILE%\AppData\Roaming\npm\vercel.cmd" --prod

echo.
echo ========================================
echo.
echo If deployment was successful, your URL
echo is shown above!
echo.
echo Save that URL - that's your website!
echo.
pause

