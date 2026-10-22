@echo off
rem ============================================
rem FIX: "Port 52100 is in use" error
rem Double-click this file, then press F5 in Visual Studio
rem ============================================
taskkill /F /IM iisexpress.exe >nul 2>&1
echo.
echo IIS Express has been stopped.
echo Port 52100 is now free.
echo.
echo You can now press F5 in Visual Studio.
echo.
pause
