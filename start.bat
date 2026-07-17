@echo off
title CitizenAssist AI - Starting...
color 0A
cls

echo.
echo  ============================================================
echo  CitizenAssist AI - Government Scheme Assistant
echo  100 Percent Offline - No Internet Required
echo  ============================================================
echo.

:: Change to the folder where this batch file lives
cd /d "%~dp0"

:: Try different python commands (Windows Store, PATH, full paths)
set PYTHON=

where python >nul 2>&1
if %errorlevel% equ 0 (
    set PYTHON=python
    goto :found
)

where python3 >nul 2>&1
if %errorlevel% equ 0 (
    set PYTHON=python3
    goto :found
)

:: Windows Store Python location
if exist "%LOCALAPPDATA%\Microsoft\WindowsApps\python.exe" (
    set PYTHON="%LOCALAPPDATA%\Microsoft\WindowsApps\python.exe"
    goto :found
)

:: Common install locations
if exist "C:\Python311\python.exe" (
    set PYTHON="C:\Python311\python.exe"
    goto :found
)
if exist "C:\Python310\python.exe" (
    set PYTHON="C:\Python310\python.exe"
    goto :found
)
if exist "C:\Python39\python.exe" (
    set PYTHON="C:\Python39\python.exe"
    goto :found
)
if exist "C:\Users\%USERNAME%\AppData\Local\Programs\Python\Python311\python.exe" (
    set PYTHON="C:\Users\%USERNAME%\AppData\Local\Programs\Python\Python311\python.exe"
    goto :found
)
if exist "C:\Users\%USERNAME%\AppData\Local\Programs\Python\Python310\python.exe" (
    set PYTHON="C:\Users\%USERNAME%\AppData\Local\Programs\Python\Python310\python.exe"
    goto :found
)

:: Python not found
echo  [ERROR] Python was not found on this computer.
echo.
echo  Please install Python from: https://www.python.org/downloads/
echo  Make sure to check "Add Python to PATH" during installation.
echo.
pause
exit /b 1

:found
echo  [OK] Python found: %PYTHON%
echo.
echo  Starting CitizenAssist AI server on port 8080...
echo.
echo  ============================================================
echo   STEP 1: Wait for the server to start (takes 2-3 seconds)
echo   STEP 2: Open Google Chrome or any browser
echo   STEP 3: Type this in the address bar and press Enter:
echo.
echo            http://localhost:8080
echo.
echo  ============================================================
echo.
echo  Opening browser automatically...
echo  (If browser does not open, manually type the address above)
echo.
echo  Press Ctrl+C to stop the server when you are done.
echo  ============================================================
echo.

:: Wait 2 seconds then open browser
timeout /t 2 /nobreak >nul

:: Open in default browser
start "" "http://localhost:8080"

:: Start the Python server (this keeps running - DO NOT CLOSE THIS WINDOW)
%PYTHON% server.py

pause
