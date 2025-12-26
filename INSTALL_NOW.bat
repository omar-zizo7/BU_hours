@echo off
chcp 65001 >nul
title تثبيت Java و Maven
color 0B

echo.
echo ========================================
echo   تثبيت Java و Maven تلقائياً
echo ========================================
echo.
echo ⚠️  يجب تشغيل هذا الملف كـ Administrator!
echo.
pause

echo.
echo [1/3] جاري تثبيت Chocolatey...
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"

if %errorlevel% neq 0 (
    echo.
    echo ❌ فشل تثبيت Chocolatey
    echo    قد تحتاج لتشغيل هذا الملف كـ Administrator
    pause
    exit /b 1
)

echo.
echo ✅ تم تثبيت Chocolatey بنجاح!
echo.

REM Refresh PATH
call refreshenv.cmd 2>nul || set PATH=%PATH%;C:\ProgramData\chocolatey\bin

echo.
echo [2/3] جاري تثبيت Java 17...
echo.

choco install openjdk17 -y

if %errorlevel% neq 0 (
    echo.
    echo ❌ فشل تثبيت Java
    pause
    exit /b 1
)

echo.
echo ✅ تم تثبيت Java بنجاح!
echo.

echo.
echo [3/3] جاري تثبيت Maven...
echo.

choco install maven -y

if %errorlevel% neq 0 (
    echo.
    echo ❌ فشل تثبيت Maven
    pause
    exit /b 1
)

echo.
echo ✅ تم تثبيت Maven بنجاح!
echo.

echo.
echo ========================================
echo   ✅ اكتمل التثبيت!
echo ========================================
echo.
echo ⚠️  مهم: أعد فتح Terminal قبل الاستخدام
echo.
echo للتحقق من التثبيت:
echo   java -version
echo   mvn -version
echo.
echo ثم شغّل: backend\QUICK_START.bat
echo.
pause


