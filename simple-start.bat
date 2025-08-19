@echo off
echo Starting Bannerlord Banner Editor 2.0 (Simple Mode)...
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

REM Use the simple package configuration
if exist "package-simple.json" (
    echo Using simple package configuration...
    copy package-simple.json package.json >nul
)

REM Install only Electron (no build tools)
echo Installing Electron...
call npm install electron@latest --save-dev
if %errorlevel% neq 0 (
    echo Error: Failed to install Electron
    echo Trying alternative installation method...
    call npm install electron@latest --save-dev --force
    if %errorlevel% neq 0 (
        echo Error: Failed to install Electron
        pause
        exit /b 1
    )
)

REM Start the application
echo Launching Banner Editor...
call npx electron . 