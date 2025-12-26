# تثبيت Java و Maven تلقائياً
# Run this script as Administrator

Write-Host "========================================" -ForegroundColor Green
Write-Host "  تثبيت Java و Maven - Advising Office Hours" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "❌ يجب تشغيل هذا الملف كـ Administrator!" -ForegroundColor Red
    Write-Host ""
    Write-Host "كيفية التشغيل:" -ForegroundColor Yellow
    Write-Host "1. اضغط كليك يمين على الملف" -ForegroundColor Yellow
    Write-Host "2. اختر 'Run with PowerShell'" -ForegroundColor Yellow
    Write-Host "3. أو 'Run as Administrator'" -ForegroundColor Yellow
    Write-Host ""
    pause
    exit
}

Write-Host "✅ تم التحقق من صلاحيات Administrator" -ForegroundColor Green
Write-Host ""

# Check if Chocolatey is installed
Write-Host "[1/3] فحص Chocolatey..." -ForegroundColor Cyan
$chocoInstalled = Get-Command choco -ErrorAction SilentlyContinue

if (-not $chocoInstalled) {
    Write-Host "Chocolatey غير مثبت. جاري التثبيت..." -ForegroundColor Yellow
    Write-Host ""
    
    try {
        Set-ExecutionPolicy Bypass -Scope Process -Force
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
        iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
        
        Write-Host "✅ تم تثبيت Chocolatey بنجاح!" -ForegroundColor Green
        Write-Host ""
        
        # Refresh environment
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
    }
    catch {
        Write-Host "❌ فشل تثبيت Chocolatey: $_" -ForegroundColor Red
        Write-Host ""
        Write-Host "يرجى تثبيته يدوياً من: https://chocolatey.org/install" -ForegroundColor Yellow
        pause
        exit
    }
} else {
    Write-Host "✅ Chocolatey موجود بالفعل" -ForegroundColor Green
    choco --version
    Write-Host ""
}

# Install Java
Write-Host "[2/3] جاري تثبيت Java 17..." -ForegroundColor Cyan
try {
    choco install openjdk17 -y --no-progress
    Write-Host "✅ تم تثبيت Java بنجاح!" -ForegroundColor Green
    Write-Host ""
} catch {
    Write-Host "❌ فشل تثبيت Java: $_" -ForegroundColor Red
    Write-Host ""
}

# Install Maven
Write-Host "[3/3] جاري تثبيت Maven..." -ForegroundColor Cyan
try {
    choco install maven -y --no-progress
    Write-Host "✅ تم تثبيت Maven بنجاح!" -ForegroundColor Green
    Write-Host ""
} catch {
    Write-Host "❌ فشل تثبيت Maven: $_" -ForegroundColor Red
    Write-Host ""
}

# Refresh environment variables
Write-Host "جاري تحديث متغيرات البيئة..." -ForegroundColor Cyan
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  التحقق من التثبيت" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Check Java
Write-Host "Java:" -ForegroundColor Cyan
try {
    $javaVersion = java -version 2>&1 | Select-Object -First 1
    Write-Host "✅ $javaVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Java غير موجود" -ForegroundColor Red
    Write-Host "   قد تحتاج لإعادة فتح Terminal" -ForegroundColor Yellow
}

Write-Host ""

# Check Maven
Write-Host "Maven:" -ForegroundColor Cyan
try {
    $mavenVersion = mvn -version 2>&1 | Select-Object -First 1
    Write-Host "✅ $mavenVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Maven غير موجود" -ForegroundColor Red
    Write-Host "   قد تحتاج لإعادة فتح Terminal" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ✅ اكتمل التثبيت!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "⚠️  مهم: أعد فتح Terminal قبل تشغيل Backend" -ForegroundColor Yellow
Write-Host ""
Write-Host "بعد إعادة فتح Terminal، شغّل:" -ForegroundColor Cyan
Write-Host "  cd backend" -ForegroundColor White
Write-Host "  QUICK_START.bat" -ForegroundColor White
Write-Host ""
pause


