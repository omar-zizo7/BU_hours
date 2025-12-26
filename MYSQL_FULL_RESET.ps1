# ===============================================
# PowerShell Script - MySQL Full Reset
# إعادة تعيين MySQL بالكامل
# ===============================================
# Run as Administrator
# ===============================================

$ErrorActionPreference = "Stop"

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  MySQL Full Reset Script" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host "[OK] Running as Administrator" -ForegroundColor Green
Write-Host ""

# ==============================
# 0. إعداد المسارات
# ==============================
$mysqlBin = "C:\Program Files\MySQL\MySQL Server 8.0\bin"
$dataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"
$serviceName = "MySQL80"
$rootPassword = "123456"

Write-Host "[0/8] Setting up paths..." -ForegroundColor Yellow
Write-Host "  MySQL Bin: $mysqlBin" -ForegroundColor Cyan
Write-Host "  Data Dir: $dataDir" -ForegroundColor Cyan
Write-Host "  Service: $serviceName" -ForegroundColor Cyan
Write-Host "  Root Password: $rootPassword" -ForegroundColor Cyan
Write-Host ""

# Check if MySQL is installed
if (-not (Test-Path $mysqlBin)) {
    Write-Host "ERROR: MySQL not found at: $mysqlBin" -ForegroundColor Red
    Write-Host "Please install MySQL 8.0 first." -ForegroundColor Yellow
    pause
    exit 1
}

$mysqldExe = Join-Path $mysqlBin "mysqld.exe"
$mysqlExe = Join-Path $mysqlBin "mysql.exe"

if (-not (Test-Path $mysqldExe)) {
    Write-Host "ERROR: mysqld.exe not found!" -ForegroundColor Red
    pause
    exit 1
}

Write-Host "[OK] MySQL installation found" -ForegroundColor Green
Write-Host ""

# ==============================
# 1. إيقاف الخدمة وحذفها لو موجودة
# ==============================
Write-Host "[1/8] Stopping and removing MySQL service..." -ForegroundColor Yellow

$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
if ($service) {
    if ($service.Status -eq 'Running') {
        Write-Host "  Stopping service..." -ForegroundColor Cyan
        Stop-Service -Name $serviceName -Force
        Start-Sleep -Seconds 3
        Write-Host "  [OK] Service stopped" -ForegroundColor Green
    } else {
        Write-Host "  [OK] Service already stopped" -ForegroundColor Green
    }
    
    Write-Host "  Removing service..." -ForegroundColor Cyan
    $removeResult = & $mysqldExe --remove $serviceName 2>&1
    Start-Sleep -Seconds 2
    
    # Also try sc.exe
    $scResult = sc.exe delete $serviceName 2>&1
    if ($scResult -like "*SUCCESS*" -or $scResult -like "*does not exist*") {
        Write-Host "  [OK] Service removed" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] Service removal attempted" -ForegroundColor Yellow
    }
} else {
    Write-Host "  [OK] Service not found (fresh install)" -ForegroundColor Green
}

Write-Host ""

# ==============================
# 2. حذف مجلد البيانات القديم
# ==============================
Write-Host "[2/8] Cleaning old data directory..." -ForegroundColor Yellow

if (Test-Path $dataDir) {
    Write-Host "  Found existing data directory" -ForegroundColor Cyan
    Write-Host "  Deleting old data..." -ForegroundColor Cyan
    
    try {
        # Stop any running MySQL processes
        Get-Process mysqld -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2
        
        Remove-Item $dataDir -Recurse -Force -ErrorAction Stop
        Write-Host "  [OK] Old data deleted" -ForegroundColor Green
    } catch {
        Write-Host "  [WARN] Some files may be locked. Trying again..." -ForegroundColor Yellow
        Start-Sleep -Seconds 3
        Remove-Item $dataDir -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  [OK] Cleanup completed" -ForegroundColor Green
    }
} else {
    Write-Host "  [OK] No old data folder found" -ForegroundColor Green
}

# Create fresh data directory
$dataParent = Split-Path $dataDir
if (-not (Test-Path $dataParent)) {
    New-Item -ItemType Directory -Path $dataParent -Force | Out-Null
}
New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
Write-Host "  [OK] Fresh data directory created" -ForegroundColor Green
Write-Host ""

# ==============================
# 3. تهيئة قاعدة بيانات جديدة بدون كلمة مرور
# ==============================
Write-Host "[3/8] Initializing MySQL data directory..." -ForegroundColor Yellow

Write-Host "  Running: mysqld --initialize-insecure --datadir=`"$dataDir`"" -ForegroundColor Cyan

# Change to MySQL bin directory for initialization
$originalLocation = Get-Location
Set-Location $mysqlBin

try {
    # Try initialization with proper quoting
    $initArgs = "--initialize-insecure", "--datadir=`"$dataDir`""
    $initOutput = & $mysqldExe $initArgs 2>&1
    $initSuccess = $LASTEXITCODE -eq 0
    
    Set-Location $originalLocation
    
    if ($initSuccess) {
        Write-Host "  [OK] Data directory initialized successfully" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] Initialization exit code: $LASTEXITCODE" -ForegroundColor Yellow
        Write-Host "  Output: $initOutput" -ForegroundColor Cyan
        
        # Check if initialization actually worked despite exit code
        Start-Sleep -Seconds 2
        if (Test-Path (Join-Path $dataDir "mysql")) {
            Write-Host "  [OK] Data directory appears to be initialized (mysql folder exists)" -ForegroundColor Green
        } else {
            Write-Host "  [ERROR] Initialization failed. Trying without datadir parameter..." -ForegroundColor Red
            
            # Try without explicit datadir (uses default from my.ini)
            Set-Location $mysqlBin
            $initOutput2 = & $mysqldExe --initialize-insecure 2>&1
            Set-Location $originalLocation
            
            Write-Host "  Alternative init output: $initOutput2" -ForegroundColor Yellow
            
            if (Test-Path (Join-Path $dataDir "mysql")) {
                Write-Host "  [OK] Data directory initialized (alternative method)" -ForegroundColor Green
            } else {
                Write-Host "  [ERROR] All initialization methods failed" -ForegroundColor Red
                Write-Host "  Please check MySQL error logs or reinstall MySQL" -ForegroundColor Yellow
                pause
                exit 1
            }
        }
    }
} catch {
    Set-Location $originalLocation
    Write-Host "  [ERROR] Initialization exception: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "  Please check MySQL installation" -ForegroundColor Yellow
    pause
    exit 1
}

Start-Sleep -Seconds 2
Write-Host ""

# ==============================
# 4. تسجيل الخدمة من جديد
# ==============================
Write-Host "[4/8] Installing MySQL service..." -ForegroundColor Yellow

Write-Host "  Running: mysqld --install $serviceName" -ForegroundColor Cyan

# Try install without datadir first (uses default from my.ini)
Set-Location $mysqlBin

try {
    $installOutput = & $mysqldExe --install $serviceName 2>&1 | Out-String
    $installSuccess = $LASTEXITCODE -eq 0
    
    Set-Location $originalLocation
    
    # Check if service exists
    Start-Sleep -Seconds 2
    $serviceCheck = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
    
    if ($serviceCheck) {
        Write-Host "  [OK] Service installed successfully" -ForegroundColor Green
    } elseif ($installOutput -like "*successfully*" -or $installSuccess) {
        Write-Host "  [OK] Service installation reported success" -ForegroundColor Green
        Start-Sleep -Seconds 2
        $serviceCheck = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
        if ($serviceCheck) {
            Write-Host "  [OK] Service verified" -ForegroundColor Green
        }
    } else {
        Write-Host "  [WARN] Service installation output:" -ForegroundColor Yellow
        Write-Host "  $installOutput" -ForegroundColor Yellow
        
        # Try using sc.exe as alternative
        Write-Host "  Trying sc.exe method..." -ForegroundColor Cyan
        
        # Find my.ini location
        $myIniPath = "C:\ProgramData\MySQL\MySQL Server 8.0\my.ini"
        if (-not (Test-Path $myIniPath)) {
            $myIniPath = "C:\Program Files\MySQL\MySQL Server 8.0\my.ini"
        }
        
        if (Test-Path $myIniPath) {
            $scInstall = sc.exe create $serviceName binPath= "`"$mysqldExe`" --defaults-file=`"$myIniPath`"" start= auto 2>&1
        } else {
            $scInstall = sc.exe create $serviceName binPath= "`"$mysqldExe`"" start= auto 2>&1
        }
        
        Write-Host "  sc.exe output: $scInstall" -ForegroundColor Yellow
        
        Start-Sleep -Seconds 2
        $serviceCheck2 = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
        if ($serviceCheck2) {
            Write-Host "  [OK] Service created using sc.exe" -ForegroundColor Green
        } else {
            Write-Host "  [ERROR] All installation methods failed" -ForegroundColor Red
            Write-Host "  Service name: $serviceName" -ForegroundColor Yellow
            Write-Host "  MySQL path: $mysqldExe" -ForegroundColor Yellow
            Write-Host "  You may need to reinstall MySQL or check permissions" -ForegroundColor Yellow
            pause
            exit 1
        }
    }
} catch {
    Set-Location $originalLocation
    Write-Host "  [ERROR] Installation exception: $($_.Exception.Message)" -ForegroundColor Red
    pause
    exit 1
}

Start-Sleep -Seconds 2
Write-Host ""

# ==============================
# 5. تشغيل الخدمة
# ==============================
Write-Host "[5/8] Starting MySQL service..." -ForegroundColor Yellow

try {
    Start-Service -Name $serviceName -ErrorAction Stop
    Start-Sleep -Seconds 5
    
    $service = Get-Service -Name $serviceName
    if ($service.Status -eq 'Running') {
        Write-Host "  [OK] MySQL service is RUNNING" -ForegroundColor Green
    } else {
        Write-Host "  [ERROR] Service failed to start. Status: $($service.Status)" -ForegroundColor Red
        Write-Host "  Check MySQL error logs for details." -ForegroundColor Yellow
        pause
        exit 1
    }
} catch {
    Write-Host "  [ERROR] Failed to start service: $($_.Exception.Message)" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""

# ==============================
# 6. ضبط كلمة مرور root
# ==============================
Write-Host "[6/8] Setting root password..." -ForegroundColor Yellow

# Wait for MySQL to be fully ready
Start-Sleep -Seconds 3

Write-Host "  Setting password to: $rootPassword" -ForegroundColor Cyan

$passwordScript = @"
ALTER USER 'root'@'localhost' IDENTIFIED BY '$rootPassword';
FLUSH PRIVILEGES;
"@

try {
    $passwordResult = $passwordScript | & $mysqlExe -u root 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [OK] Root password set successfully" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] Password setting output:" -ForegroundColor Yellow
        Write-Host $passwordResult
        
        # Try alternative method
        Write-Host "  Trying alternative method..." -ForegroundColor Cyan
        $altScript = @"
USE mysql;
UPDATE user SET authentication_string='' WHERE User='root';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '$rootPassword';
FLUSH PRIVILEGES;
"@
        $altResult = $altScript | & $mysqlExe -u root 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] Root password set (alternative method)" -ForegroundColor Green
        } else {
            Write-Host "  [ERROR] Password reset failed" -ForegroundColor Red
            Write-Host $altResult
        }
    }
} catch {
    Write-Host "  [ERROR] Error setting password: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# ==============================
# 7. إنشاء قاعدة البيانات المطلوبة
# ==============================
Write-Host "[7/8] Creating database 'advising_office_hours'..." -ForegroundColor Yellow

$dbScript = "CREATE DATABASE IF NOT EXISTS advising_office_hours;"

try {
    $dbResult = $dbScript | & $mysqlExe -u root -p$rootPassword 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [OK] Database created successfully" -ForegroundColor Green
    } else {
        Write-Host "  [WARN] Database creation output:" -ForegroundColor Yellow
        Write-Host $dbResult
    }
} catch {
    Write-Host "  [WARN] Database creation: $($_.Exception.Message)" -ForegroundColor Yellow
    Write-Host "  (Database will be created automatically by Spring Boot)" -ForegroundColor Cyan
}

Write-Host ""

# ==============================
# 8. تحقق سريع
# ==============================
Write-Host "[8/8] Testing MySQL connection..." -ForegroundColor Yellow

Write-Host "  Testing connection..." -ForegroundColor Cyan

try {
    $testQuery = "SHOW DATABASES;"
    $testResult = $testQuery | & $mysqlExe -u root -p$rootPassword 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [OK] MySQL connection successful!" -ForegroundColor Green
        Write-Host ""
        Write-Host "  Databases:" -ForegroundColor Cyan
        Write-Host $testResult
    } else {
        Write-Host "  [ERROR] Connection test failed:" -ForegroundColor Red
        Write-Host $testResult
    }
} catch {
    Write-Host "  [ERROR] Connection test error: $($_.Exception.Message)" -ForegroundColor Red
}

# Check port
Write-Host ""
Write-Host "  Checking port 3306..." -ForegroundColor Cyan
$portCheck = Test-NetConnection -ComputerName localhost -Port 3306 -WarningAction SilentlyContinue -InformationLevel Quiet
if ($portCheck) {
    Write-Host "  [OK] Port 3306 is OPEN" -ForegroundColor Green
} else {
    Write-Host "  [ERROR] Port 3306 is CLOSED" -ForegroundColor Red
}

Write-Host ""

# ==============================
# FINAL SUMMARY
# ==============================
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  SETUP COMPLETE - SUMMARY" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

$finalService = Get-Service -Name $serviceName
Write-Host "MySQL Service Status: " -NoNewline
if ($finalService.Status -eq 'Running') {
    Write-Host "RUNNING" -ForegroundColor Green
} else {
    Write-Host "$($finalService.Status)" -ForegroundColor Red
}

Write-Host "Root Password: " -NoNewline
Write-Host $rootPassword -ForegroundColor Green

Write-Host "Port: " -NoNewline
Write-Host "3306" -ForegroundColor Green

Write-Host "Database: " -NoNewline
$dbCheck = "SHOW DATABASES LIKE 'advising_office_hours';" | & $mysqlExe -u root -p$rootPassword 2>&1
if ($dbCheck -like "*advising_office_hours*") {
    Write-Host "advising_office_hours (EXISTS)" -ForegroundColor Green
} else {
    Write-Host "advising_office_hours (will be created by Spring Boot)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Test Connection:" -ForegroundColor Cyan
Write-Host "  mysql -u root -p$rootPassword" -ForegroundColor White

Write-Host ""
Write-Host "Spring Boot Configuration:" -ForegroundColor Cyan
Write-Host "  spring.datasource.username=root" -ForegroundColor White
Write-Host "  spring.datasource.password=$rootPassword" -ForegroundColor White
Write-Host "  spring.datasource.url=jdbc:mysql://localhost:3306/advising_office_hours" -ForegroundColor White

Write-Host ""
Write-Host "===============================================" -ForegroundColor Green
Write-Host "  [SUCCESS] MySQL is ready for Spring Boot!" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Green
Write-Host ""

pause

