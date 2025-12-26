@echo off
chcp 65001 >nul
echo ========================================
echo   نظام حجز مواعيد الإرشاد الجامعي
echo ========================================
echo.
echo جاري تثبيت المكتبات...
echo.
call npm install
if %errorlevel% neq 0 (
    echo.
    echo حدث خطأ في التثبيت!
    echo تأكد من أن Node.js مثبت على جهازك
    pause
    exit /b 1
)
echo.
echo ========================================
echo   تم التثبيت بنجاح!
echo ========================================
echo.
echo جاري تشغيل المشروع...
echo.
echo سيتم فتح المتصفح تلقائياً على:
echo http://localhost:3000
echo.
echo اضغط Ctrl+C لإيقاف الخادم
echo.
call npm run dev
pause


