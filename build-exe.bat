@echo off
echo Building Bannerlord Banner Editor 2.0 - Standalone Executable...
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

REM Use the build package configuration
echo Using build configuration...
copy package-build.json package.json >nul

REM Check if favicon.ico exists and is valid
if exist "favicon.ico" (
    echo Found favicon.ico - checking size...
    echo Note: Icon must be at least 256x256 pixels for Windows installer
    echo If build fails, run create-icon.bat for instructions
    echo.
)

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
echo Building standalone executable...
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
echo Users can now:
echo 1. Run the installer
echo 2. Launch from Start Menu or Desktop shortcut
echo 3. No command prompt needed!
echo.
pause 