# ===============================================
# MySQL Simple Reset - Alternative Method
# ===============================================
# Run as Administrator
# ===============================================

$ErrorActionPreference = "Continue"

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  MySQL Simple Reset Script" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# Check Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "ERROR: Run as Administrator!" -ForegroundColor Red
    pause
    exit 1
}

# Paths
$mysqlBin = "C:\Program Files\MySQL\MySQL Server 8.0\bin"
$dataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"
$serviceName = "MySQL80"
$rootPassword = "123456"

# Check MySQL
if (-not (Test-Path $mysqlBin)) {
    Write-Host "ERROR: MySQL not found!" -ForegroundColor Red
    pause
    exit 1
}

$mysqldExe = Join-Path $mysqlBin "mysqld.exe"
$mysqlExe = Join-Path $mysqlBin "mysql.exe"

Write-Host "[1/6] Stopping MySQL service..." -ForegroundColor Yellow
$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
if ($service -and $service.Status -eq 'Running') {
    Stop-Service -Name $serviceName -Force
    Start-Sleep -Seconds 3
}
Write-Host "[OK] Service stopped" -ForegroundColor Green
Write-Host ""

Write-Host "[2/6] Removing MySQL service..." -ForegroundColor Yellow
& $mysqldExe --remove $serviceName 2>&1 | Out-Null
sc.exe delete $serviceName 2>&1 | Out-Null
Start-Sleep -Seconds 2
Write-Host "[OK] Service removed" -ForegroundColor Green
Write-Host ""

Write-Host "[3/6] Cleaning data directory..." -ForegroundColor Yellow
Get-Process mysqld -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

if (Test-Path $dataDir) {
    Remove-Item $dataDir -Recurse -Force -ErrorAction SilentlyContinue
}
New-Item -ItemType Directory -Path $dataDir -Force | Out-Null
Write-Host "[OK] Data directory cleaned" -ForegroundColor Green
Write-Host ""

Write-Host "[4/6] Initializing MySQL..." -ForegroundColor Yellow
$originalLocation = Get-Location
Set-Location $mysqlBin

# Try initialization
$initResult = & $mysqldExe --initialize-insecure --datadir="$dataDir" 2>&1 | Out-String

Set-Location $originalLocation
Start-Sleep -Seconds 3

# Check if mysql folder was created
if (Test-Path (Join-Path $dataDir "mysql")) {
    Write-Host "[OK] MySQL initialized" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Initialization may have failed" -ForegroundColor Red
    Write-Host "Output: $initResult" -ForegroundColor Yellow
    Write-Host "Trying to continue anyway..." -ForegroundColor Yellow
}
Write-Host ""

Write-Host "[5/6] Installing MySQL service..." -ForegroundColor Yellow
Set-Location $mysqlBin

# Try install
$installResult = & $mysqldExe --install $serviceName 2>&1 | Out-String

Set-Location $originalLocation
Start-Sleep -Seconds 2

# Verify service
$serviceCheck = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
if ($serviceCheck) {
    Write-Host "[OK] Service installed" -ForegroundColor Green
} else {
    Write-Host "[ERROR] Service not found. Trying sc.exe..." -ForegroundColor Red
    
    # Try sc.exe
    $myIni = "C:\ProgramData\MySQL\MySQL Server 8.0\my.ini"
    if (Test-Path $myIni) {
        sc.exe create $serviceName binPath= "`"$mysqldExe`" --defaults-file=`"$myIni`"" start= auto 2>&1 | Out-Null
    } else {
        sc.exe create $serviceName binPath= "`"$mysqldExe`"" start= auto 2>&1 | Out-Null
    }
    
    Start-Sleep -Seconds 2
    $serviceCheck2 = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
    if ($serviceCheck2) {
        Write-Host "[OK] Service created with sc.exe" -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Failed to create service" -ForegroundColor Red
        Write-Host "You may need to reinstall MySQL" -ForegroundColor Yellow
        pause
        exit 1
    }
}
Write-Host ""

Write-Host "[6/6] Starting MySQL and setting password..." -ForegroundColor Yellow
try {
    Start-Service -Name $serviceName
    Start-Sleep -Seconds 5
    
    $service = Get-Service -Name $serviceName
    if ($service.Status -eq 'Running') {
        Write-Host "[OK] MySQL service is RUNNING" -ForegroundColor Green
        
        # Set password
        Write-Host "Setting root password..." -ForegroundColor Cyan
        $pwdScript = "ALTER USER 'root'@'localhost' IDENTIFIED BY '$rootPassword'; FLUSH PRIVILEGES;"
        $pwdResult = $pwdScript | & $mysqlExe -u root 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] Password set to: $rootPassword" -ForegroundColor Green
        } else {
            Write-Host "[WARN] Password setting output: $pwdResult" -ForegroundColor Yellow
        }
        
        # Create database
        Write-Host "Creating database..." -ForegroundColor Cyan
        $dbScript = "CREATE DATABASE IF NOT EXISTS advising_office_hours;"
        $dbResult = $dbScript | & $mysqlExe -u root -p$rootPassword 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK] Database created" -ForegroundColor Green
        }
        
    } else {
        Write-Host "[ERROR] Service failed to start" -ForegroundColor Red
        pause
        exit 1
    }
} catch {
    Write-Host "[ERROR] $($_.Exception.Message)" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""
Write-Host "===============================================" -ForegroundColor Green
Write-Host "  MySQL Setup Complete!" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Green
Write-Host ""
Write-Host "Service Status: " -NoNewline
$finalService = Get-Service -Name $serviceName
Write-Host $finalService.Status -ForegroundColor Green
Write-Host "Root Password: $rootPassword" -ForegroundColor Green
Write-Host ""
Write-Host "Test: mysql -u root -p$rootPassword" -ForegroundColor Cyan
Write-Host ""

pause

