@echo off
echo Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo Installation failed!
    pause
    exit /b 1
)
echo.
echo Starting development server...
call npm run dev


