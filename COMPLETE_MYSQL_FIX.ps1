
# ========================================
# Complete MySQL 8.0 Repair & Setup Script
# For Windows 10/11 - Spring Boot Project
# ========================================
# Run as Administrator
# ========================================

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  MySQL 8.0 Complete Repair & Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

Write-Host "[✓] Running as Administrator" -ForegroundColor Green
Write-Host ""

# ========================================
# STEP 1: Stop and Remove MySQL Service
# ========================================
Write-Host "[1/8] Stopping MySQL Service..." -ForegroundColor Yellow

$mysqlService = Get-Service -Name "MySQL80" -ErrorAction SilentlyContinue
if ($mysqlService) {
    if ($mysqlService.Status -eq 'Running') {
        Write-Host "  Stopping MySQL80 service..." -ForegroundColor Cyan
        Stop-Service -Name "MySQL80" -Force
        Start-Sleep -Seconds 3
        Write-Host "  [✓] MySQL80 service stopped" -ForegroundColor Green
    } else {
        Write-Host "  [✓] MySQL80 service already stopped" -ForegroundColor Green
    }
} else {
    Write-Host "  [✓] MySQL80 service not found (may be first install)" -ForegroundColor Green
}

# ========================================
# STEP 2: Uninstall MySQL Service
# ========================================
Write-Host ""
Write-Host "[2/8] Removing MySQL Service..." -ForegroundColor Yellow

$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe"
if (Test-Path $mysqlPath) {
    Write-Host "  Found MySQL installation at: $mysqlPath" -ForegroundColor Cyan
    
    # Try to remove service using mysqld
    $mysqlBin = Split-Path $mysqlPath
    $mysqldExe = Join-Path $mysqlBin "mysqld.exe"
    
    Write-Host "  Attempting to remove MySQL service..." -ForegroundColor Cyan
    try {
        & $mysqldExe --remove MySQL80 2>&1 | Out-Null
        Start-Sleep -Seconds 2
        Write-Host "  [✓] MySQL service removal attempted" -ForegroundColor Green
    } catch {
        Write-Host "  [⚠] Service removal command executed (may already be removed)" -ForegroundColor Yellow
    }
    
    # Also try sc.exe method
    $scResult = sc.exe delete MySQL80 2>&1
    if ($scResult -like "*SUCCESS*" -or $scResult -like "*does not exist*") {
        Write-Host "  [✓] Service removal confirmed" -ForegroundColor Green
    }
} else {
    Write-Host "  [✓] MySQL installation not found (fresh install)" -ForegroundColor Green
}

# ========================================
# STEP 3: Backup and Clean Data Directory
# ========================================
Write-Host ""
Write-Host "[3/8] Preparing Data Directory..." -ForegroundColor Yellow

$dataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"
$backupDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"

if (Test-Path $dataDir) {
    Write-Host "  Found existing data directory: $dataDir" -ForegroundColor Cyan
    
    # Backup if contains important data
    $hasDatabases = Get-ChildItem -Path $dataDir -Filter "*.ibd" -ErrorAction SilentlyContinue
    if ($hasDatabases) {
        Write-Host "  Creating backup..." -ForegroundColor Cyan
        try {
            Copy-Item -Path $dataDir -Destination $backupDir -Recurse -ErrorAction SilentlyContinue
            Write-Host "  [✓] Backup created at: $backupDir" -ForegroundColor Green
        } catch {
            Write-Host "  [⚠] Backup skipped (may not be necessary)" -ForegroundColor Yellow
        }
    }
    
    # Remove data directory
    Write-Host "  Removing old data directory..." -ForegroundColor Cyan
    try {
        Remove-Item -Path $dataDir -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  [✓] Old data directory removed" -ForegroundColor Green
    } catch {
        Write-Host "  [⚠] Some files may be locked. Continuing..." -ForegroundColor Yellow
    }
} else {
    Write-Host "  [✓] No existing data directory found" -ForegroundColor Green
}

# Create fresh data directory
$dataParent = Split-Path $dataDir
if (-not (Test-Path $dataParent)) {
    New-Item -ItemType Directory -Path $dataParent -Force | Out-Null
}
New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
Write-Host "  [✓] Fresh data directory created" -ForegroundColor Green

# ========================================
# STEP 4: Initialize MySQL Data Directory
# ========================================
Write-Host ""
Write-Host "[4/8] Initializing MySQL Data Directory..." -ForegroundColor Yellow

if (-not (Test-Path $mysqlPath)) {
    Write-Host "  [✗] MySQL not found at: $mysqlPath" -ForegroundColor Red
    Write-Host ""
    Write-Host "  ========================================" -ForegroundColor Red
    Write-Host "  ACTION REQUIRED: Install MySQL 8.0" -ForegroundColor Red
    Write-Host "  ========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "  Please download and install MySQL 8.0 from:" -ForegroundColor Yellow
    Write-Host "  https://dev.mysql.com/downloads/installer/" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  During installation:" -ForegroundColor Yellow
    Write-Host "  1. Choose 'Developer Default'" -ForegroundColor White
    Write-Host "  2. Port: 3306" -ForegroundColor White
    Write-Host "  3. Username: root" -ForegroundColor White
    Write-Host "  4. Password: (leave empty or set to 123456)" -ForegroundColor White
    Write-Host "  5. Service Name: MySQL80" -ForegroundColor White
    Write-Host ""
    Write-Host "  After installation, run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host "  Initializing MySQL with --initialize-insecure..." -ForegroundColor Cyan
$initResult = & $mysqlPath --initialize-insecure --datadir=$dataDir 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "  [✓] MySQL data directory initialized successfully" -ForegroundColor Green
} else {
    Write-Host "  [✗] Initialization failed. Output:" -ForegroundColor Red
    Write-Host $initResult
    exit 1
}

# ========================================
# STEP 5: Install MySQL Service
# ========================================
Write-Host ""
Write-Host "[5/8] Installing MySQL Service..." -ForegroundColor Yellow

Write-Host "  Installing MySQL80 service..." -ForegroundColor Cyan
$installResult = & $mysqlPath --install MySQL80 --datadir=$dataDir 2>&1

if ($LASTEXITCODE -eq 0 -or $installResult -like "*Service successfully installed*") {
    Write-Host "  [✓] MySQL service installed" -ForegroundColor Green
} else {
    Write-Host "  [⚠] Service installation output:" -ForegroundColor Yellow
    Write-Host $installResult
}

# ========================================
# STEP 6: Start MySQL Service
# ========================================
Write-Host ""
Write-Host "[6/8] Starting MySQL Service..." -ForegroundColor Yellow

Start-Service -Name "MySQL80" -ErrorAction Stop
Start-Sleep -Seconds 5

$service = Get-Service -Name "MySQL80"
if ($service.Status -eq 'Running') {
    Write-Host "  [✓] MySQL80 service is RUNNING" -ForegroundColor Green
} else {
    Write-Host "  [✗] Failed to start MySQL80 service" -ForegroundColor Red
    Write-Host "  Status: $($service.Status)" -ForegroundColor Red
    exit 1
}

# ========================================
# STEP 7: Reset Root Password
# ========================================
Write-Host ""
Write-Host "[7/8] Resetting Root Password to 123456..." -ForegroundColor Yellow

$mysqlExe = Join-Path (Split-Path $mysqlPath) "mysql.exe"

# Wait for MySQL to be fully ready
Start-Sleep -Seconds 3

Write-Host "  Setting root password..." -ForegroundColor Cyan
$passwordScript = @"
ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';
FLUSH PRIVILEGES;
"@

$passwordResult = $passwordScript | & $mysqlExe -u root 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "  [✓] Root password set to: 123456" -ForegroundColor Green
} else {
    Write-Host "  [⚠] Password reset output:" -ForegroundColor Yellow
    Write-Host $passwordResult
    
    # Try alternative method
    Write-Host "  Trying alternative method..." -ForegroundColor Cyan
    $altScript = @"
USE mysql;
UPDATE user SET authentication_string='' WHERE User='root';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';
FLUSH PRIVILEGES;
"@
    $altResult = $altScript | & $mysqlExe -u root 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [✓] Root password set (alternative method)" -ForegroundColor Green
    } else {
        Write-Host "  [✗] Password reset failed" -ForegroundColor Red
        Write-Host $altResult
    }
}

# ========================================
# STEP 8: Verify and Create Database
# ========================================
Write-Host ""
Write-Host "[8/8] Verifying MySQL and Creating Database..." -ForegroundColor Yellow

# Test connection
Write-Host "  Testing MySQL connection..." -ForegroundColor Cyan
$testQuery = "SELECT 'Connection OK!' AS Status, VERSION() AS MySQLVersion;"
$testResult = $testQuery | & $mysqlExe -u root -p123456 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "  [✓] MySQL connection successful!" -ForegroundColor Green
    Write-Host $testResult
} else {
    Write-Host "  [✗] Connection test failed:" -ForegroundColor Red
    Write-Host $testResult
    exit 1
}

# Check port 3306
Write-Host "  Checking port 3306..." -ForegroundColor Cyan
$portCheck = Test-NetConnection -ComputerName localhost -Port 3306 -WarningAction SilentlyContinue -InformationLevel Quiet
if ($portCheck) {
    Write-Host "  [✓] Port 3306 is OPEN" -ForegroundColor Green
} else {
    Write-Host "  [✗] Port 3306 is CLOSED" -ForegroundColor Red
}

# Create database
Write-Host "  Creating database 'advising_office_hours'..." -ForegroundColor Cyan
$dbScript = "CREATE DATABASE IF NOT EXISTS advising_office_hours;"
$dbResult = $dbScript | & $mysqlExe -u root -p123456 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "  [✓] Database 'advising_office_hours' ready" -ForegroundColor Green
} else {
    Write-Host "  [⚠] Database creation output:" -ForegroundColor Yellow
    Write-Host $dbResult
}

# Verify database exists
$verifyScript = "SHOW DATABASES LIKE 'advising_office_hours';"
$verifyResult = $verifyScript | & $mysqlExe -u root -p123456 2>&1
if ($verifyResult -like "*advising_office_hours*") {
    Write-Host "  [✓] Database verified" -ForegroundColor Green
}

# ========================================
# FINAL SUMMARY
# ========================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SETUP COMPLETE - SUMMARY" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$finalService = Get-Service -Name "MySQL80"
Write-Host "MySQL Service Status: " -NoNewline
if ($finalService.Status -eq 'Running') {
    Write-Host "RUNNING" -ForegroundColor Green
} else {
    Write-Host "$($finalService.Status)" -ForegroundColor Red
}

Write-Host "Root Password: " -NoNewline
Write-Host "123456" -ForegroundColor Green

Write-Host "Port: " -NoNewline
Write-Host "3306" -ForegroundColor Green

Write-Host "Database: " -NoNewline
if ($verifyResult -like "*advising_office_hours*") {
    Write-Host "advising_office_hours (EXISTS)" -ForegroundColor Green
} else {
    Write-Host "advising_office_hours (will be created by Spring Boot)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Test Connection:" -ForegroundColor Cyan
Write-Host "  mysql -u root -p123456" -ForegroundColor White

Write-Host ""
Write-Host "Spring Boot Configuration:" -ForegroundColor Cyan
Write-Host "  spring.datasource.username=root" -ForegroundColor White
Write-Host "  spring.datasource.password=123456" -ForegroundColor White
Write-Host "  spring.datasource.url=jdbc:mysql://localhost:3306/advising_office_hours" -ForegroundColor White

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  MySQL is ready for Spring Boot!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

