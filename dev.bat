@echo off
echo Starting Bannerlord Banner Editor 2.0 in development mode...
echo.

echo Installing dependencies (if needed)...
call npm install
if %errorlevel% neq 0 (
    echo Error: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo Starting development server...
call npm start 