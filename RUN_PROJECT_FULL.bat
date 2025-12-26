@echo off
chcp 65001 >nul
title Advising Office Hours - Launcher
cls

echo ========================================================
echo   Advising Office Hours - Unified Launcher
echo   Analyzes setup and starts both Backend & Frontend
echo ========================================================
echo.

REM 1. Check Prerequisites
echo [1/3] Checking System Prerequisites...

REM Check Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed or not in PATH.
    echo Please install Java 17+: https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b
) else (
    echo   [OK] Java found.
)

REM Check Maven
call mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Maven is not installed or not in PATH.
    echo Please install Maven: https://maven.apache.org/download.cgi
    pause
    exit /b
) else (
    echo   [OK] Maven found.
)

REM Check Node.js
node -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] Node.js command not found in PATH.
    echo Node.js is REQUIRED to run the User Interface (React Frontend).
    echo If you have installed it, you might need to restart your computer.
    echo.
    echo Attempting to proceed anyway...
) else (
    echo   [OK] Node.js found.
)

REM Check MySQL Port
powershell -Command "if (Test-NetConnection -ComputerName localhost -Port 3306 -WarningAction SilentlyContinue -InformationLevel Quiet) { exit 0 } else { exit 1 }"
if %errorlevel% neq 0 (
    echo [ERROR] Port 3306 is closed. MySQL does not seem to be running.
    echo Please start your MySQL Service.
    pause
    exit /b
) else (
    echo   [OK] MySQL is listening on port 3306.
)

echo.
echo [2/3] Starting Backend Server...
echo Launching Spring Boot in a new window...
start "Backend - Advising Office Hours" cmd /k "cd backend && title Backend Server && echo Starting Spring Boot... && mvn spring-boot:run"

echo.
echo Waiting 15 seconds for backend to initialize...
timeout /t 15 /nobreak >nul

echo.
echo [3/3] Starting Frontend...
echo Launching React/Vite in a new window...
start "Frontend - Advising Office Hours" cmd /k "title Frontend Server && echo Starting Vite... && npm run dev"

echo.
echo ========================================================
echo   SYSTEM LAUNCHED SUCCESSFULLY
echo ========================================================
echo.
echo 1. The Backend window will show logs. Look for "Started AdvisingApplication".
echo 2. The Frontend window will show "Local: http://localhost:3000".
echo 3. The browser should open automatically (or go to http://localhost:3000).
echo.
echo If you have issues, check the other windows for errors.
echo.
pause
