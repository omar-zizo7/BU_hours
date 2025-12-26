@echo off
chcp 65001 >nul
title تثبيت Java و Maven
color 0A

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║     تثبيت Java و Maven - Advising Office Hours            ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo هذا الملف سيقوم بـ:
echo   1. تثبيت Chocolatey
echo   2. تثبيت Java 17
echo   3. تثبيت Maven
echo.
echo ⚠️  يجب تشغيل هذا الملف كـ Administrator!
echo.
echo اضغط أي مفتاح للمتابعة...
pause >nul

echo.
echo جاري التثبيت... قد يستغرق 5-10 دقائق
echo.

REM Install Chocolatey
echo [1/3] تثبيت Chocolatey...
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"

if %errorlevel% neq 0 (
    echo.
    echo ❌ فشل تثبيت Chocolatey
    echo    تأكد من تشغيل الملف كـ Administrator
    echo.
    pause
    exit /b 1
)

echo ✅ تم!
echo.

REM Refresh environment
call refreshenv.cmd 2>nul
set PATH=%PATH%;C:\ProgramData\chocolatey\bin

REM Install Java
echo [2/3] تثبيت Java 17...
choco install openjdk17 -y --no-progress

if %errorlevel% neq 0 (
    echo.
    echo ❌ فشل تثبيت Java
    pause
    exit /b 1
)

echo ✅ تم!
echo.

REM Install Maven
echo [3/3] تثبيت Maven...
choco install maven -y --no-progress

if %errorlevel% neq 0 (
    echo.
    echo ❌ فشل تثبيت Maven
    pause
    exit /b 1
)

echo ✅ تم!
echo.

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║     ✅ اكتمل التثبيت بنجاح!                              ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo ⚠️  مهم جداً: أعد فتح Terminal الآن
echo.
echo بعد إعادة فتح Terminal:
echo   1. cd backend
echo   2. QUICK_START.bat
echo.
pause


