@echo off
echo Starting Bannerlord Banner Editor 2.0 (Server Mode)...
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

REM Use the server package configuration
if exist "package-simple.json" (
    echo Using server package configuration...
    copy package-simple.json package.json >nul
)

REM Update package.json to use main-server.js
echo Updating package.json to use server version...
powershell -Command "(Get-Content package.json) -replace 'main-simple.js', 'main-server.js' | Set-Content package.json"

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
echo Launching Banner Editor (Server Mode)...
call npx electron . 