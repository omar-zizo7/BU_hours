@echo off
chcp 65001 >nul
title تثبيت Java و Maven
color 0B

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║     تثبيت Java و Maven تلقائياً                        ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo ⚠️  هذا الملف يحتاج صلاحيات Administrator
echo.
echo جاري تشغيل PowerShell script...
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0INSTALL_ALL.ps1"

pause


