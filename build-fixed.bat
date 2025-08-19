@echo off
echo Building Bannerlord Banner Editor 2.0 - Fixed Paths Version...
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    echo.
    pause
    exit /b 1
)

REM Fix the static paths in the JavaScript file
echo Fixing static paths in appac9b.js...
node fix-static-paths.js
if %errorlevel% neq 0 (
    echo Error: Failed to fix static paths
    pause
    exit /b 1
)

REM Use the build package configuration but with simple loading
echo Using build configuration with simple loading...
copy package-build.json package.json >nul

REM Update package.json to use main-simple-load.js
echo Updating package.json to use simple loading version...
powershell -Command "(Get-Content package.json) -replace 'main-server.js', 'main-simple-load.js' | Set-Content package.json"

REM Install dependencies
echo Installing dependencies...
call npm install electron@latest --save-dev
if %errorlevel% neq 0 (
    echo Error: Failed to install Electron
    pause
    exit /b 1
)

REM Install electron-builder
echo Installing electron-builder...
call npm install electron-builder@latest --save-dev
if %errorlevel% neq 0 (
    echo Error: Failed to install electron-builder
    pause
    exit /b 1
)

REM Build the executable
echo.
echo Building standalone executable (Fixed Paths)...
echo This may take a few minutes...
call npm run dist
if %errorlevel% neq 0 (
    echo Error: Failed to build executable
    pause
    exit /b 1
)

echo.
echo Build completed successfully!
echo.
echo The installer can be found in the 'dist' folder:
echo - Bannerlord Banner Editor Setup.exe
echo.
echo This version has fixed static paths and should work properly!
echo.
pause 