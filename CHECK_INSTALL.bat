@echo off
chcp 65001 >nul
title التحقق من التثبيت
color 0B

echo.
echo ========================================
echo   التحقق من تثبيت Java و Maven
echo ========================================
echo.

echo [1] فحص Java...
java -version 2>nul
if %errorlevel% equ 0 (
    echo ✅ Java مثبت بنجاح!
) else (
    echo ❌ Java غير موجود
    echo    قد تحتاج لإعادة فتح Terminal
    echo    أو التثبيت لم يكتمل
)
echo.

echo [2] فحص Maven...
mvn -version 2>nul
if %errorlevel% equ 0 (
    echo ✅ Maven مثبت بنجاح!
) else (
    echo ❌ Maven غير موجود
    echo    قد تحتاج لإعادة فتح Terminal
    echo    أو التثبيت لم يكتمل
)
echo.

echo ========================================
echo.
if exist "C:\Program Files\Java" (
    echo ✅ مجلد Java موجود في: C:\Program Files\Java
) else (
    echo ⚠️  مجلد Java غير موجود
)
echo.

if exist "C:\Program Files\Apache\maven" (
    echo ✅ مجلد Maven موجود في: C:\Program Files\Apache\maven
) else (
    echo ⚠️  مجلد Maven غير موجود
)
echo.

pause


