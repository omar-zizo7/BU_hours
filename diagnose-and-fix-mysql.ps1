# MySQL Complete Diagnosis and Fix Script
# Run as Administrator

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  MySQL Diagnosis & Fix Tool" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Step 1: Check MySQL Service
Write-Host "[1/6] Checking MySQL Service..." -ForegroundColor Yellow
$services = Get-Service | Where-Object {$_.Name -like "*mysql*" -or $_.DisplayName -like "*mysql*"}
if ($services) {
    Write-Host "Found MySQL services:" -ForegroundColor Green
    $services | Format-Table Name, DisplayName, Status -AutoSize
    
    $mysqlService = $services | Where-Object {$_.Name -eq "MySQL80" -or $_.Name -like "MySQL*"} | Select-Object -First 1
    
    if ($mysqlService) {
        Write-Host "`nUsing service: $($mysqlService.Name)" -ForegroundColor Cyan
        
        if ($mysqlService.Status -eq 'Running') {
            Write-Host "✅ MySQL service is RUNNING" -ForegroundColor Green
        } else {
            Write-Host "❌ MySQL service is STOPPED" -ForegroundColor Red
            Write-Host "Attempting to start..." -ForegroundColor Yellow
            try {
                Start-Service -Name $mysqlService.Name
                Start-Sleep -Seconds 5
                $mysqlService.Refresh()
                if ($mysqlService.Status -eq 'Running') {
                    Write-Host "✅ MySQL service started successfully!" -ForegroundColor Green
                } else {
                    Write-Host "❌ Failed to start service. Status: $($mysqlService.Status)" -ForegroundColor Red
                }
            } catch {
                Write-Host "❌ Error starting service: $($_.Exception.Message)" -ForegroundColor Red
                Write-Host "`nManual fix required:" -ForegroundColor Yellow
                Write-Host "1. Open Services (Win+R, type: services.msc)" -ForegroundColor White
                Write-Host "2. Find: $($mysqlService.Name)" -ForegroundColor White
                Write-Host "3. Right-click -> Start" -ForegroundColor White
                Write-Host "4. Check error message if it fails" -ForegroundColor White
            }
        }
    } else {
        Write-Host "❌ MySQL80 service not found!" -ForegroundColor Red
    }
} else {
    Write-Host "❌ No MySQL services found!" -ForegroundColor Red
    Write-Host "MySQL may not be installed as a Windows service." -ForegroundColor Yellow
}

# Step 2: Check MySQL Installation
Write-Host "`n[2/6] Checking MySQL Installation..." -ForegroundColor Yellow
$mysqlPaths = @(
    "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe",
    "C:\Program Files (x86)\MySQL\MySQL Server 8.0\bin\mysqld.exe",
    "C:\mysql\bin\mysqld.exe",
    "C:\xampp\mysql\bin\mysqld.exe"
)

$mysqlPath = $null
foreach ($path in $mysqlPaths) {
    if (Test-Path $path) {
        $mysqlPath = $path
        Write-Host "✅ MySQL found at: $path" -ForegroundColor Green
        break
    }
}

if (-not $mysqlPath) {
    $mysqlPath = (Get-Command mysqld -ErrorAction SilentlyContinue).Source
    if ($mysqlPath) {
        Write-Host "✅ MySQL found in PATH: $mysqlPath" -ForegroundColor Green
    } else {
        Write-Host "❌ MySQL not found!" -ForegroundColor Red
        Write-Host "Please install MySQL or check installation." -ForegroundColor Yellow
    }
}

# Step 3: Check Port 3306
Write-Host "`n[3/6] Checking Port 3306..." -ForegroundColor Yellow
$portCheck = Test-NetConnection -ComputerName localhost -Port 3306 -WarningAction SilentlyContinue -InformationLevel Quiet
if ($portCheck) {
    Write-Host "✅ Port 3306 is OPEN (MySQL is listening)" -ForegroundColor Green
} else {
    Write-Host "❌ Port 3306 is CLOSED (MySQL is not listening)" -ForegroundColor Red
    Write-Host "This confirms MySQL service is not running." -ForegroundColor Yellow
}

# Step 4: Check Data Directory
Write-Host "`n[4/6] Checking MySQL Data Directory..." -ForegroundColor Yellow
$dataDirs = @(
    "C:\ProgramData\MySQL\MySQL Server 8.0\Data",
    "C:\mysql\data",
    "C:\xampp\mysql\data"
)

$dataDir = $null
foreach ($dir in $dataDirs) {
    if (Test-Path $dir) {
        $dataDir = $dir
        Write-Host "✅ Data directory found: $dir" -ForegroundColor Green
        break
    }
}

if (-not $dataDir) {
    Write-Host "⚠️  Data directory not found in standard locations" -ForegroundColor Yellow
}

# Step 5: Test MySQL Connection
Write-Host "`n[5/6] Testing MySQL Connection..." -ForegroundColor Yellow
$mysqlExe = $null
if ($mysqlPath) {
    $mysqlBin = Split-Path $mysqlPath
    $mysqlExe = Join-Path $mysqlBin "mysql.exe"
}

if (-not $mysqlExe -or -not (Test-Path $mysqlExe)) {
    $mysqlExe = (Get-Command mysql -ErrorAction SilentlyContinue).Source
}

if ($mysqlExe) {
    Write-Host "Testing connection with: mysql -u root -p123456" -ForegroundColor Cyan
    $testResult = "SELECT 'Connection OK!' AS Status, NOW() AS Time;" | & $mysqlExe -u root -p123456 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ MySQL connection SUCCESSFUL!" -ForegroundColor Green
        Write-Host $testResult
    } else {
        Write-Host "❌ MySQL connection FAILED" -ForegroundColor Red
        Write-Host "Error output:" -ForegroundColor Yellow
        Write-Host $testResult
        
        if ($testResult -like "*ERROR 2003*" -or $testResult -like "*10061*") {
            Write-Host "`n🔧 FIX: MySQL service is not running!" -ForegroundColor Yellow
            Write-Host "Solution: Start MySQL service (see Step 1 above)" -ForegroundColor White
        } elseif ($testResult -like "*ERROR 1045*" -or $testResult -like "*Access denied*") {
            Write-Host "`n🔧 FIX: Wrong password!" -ForegroundColor Yellow
            Write-Host "Solution: Run fix-mysql.ps1 to reset password" -ForegroundColor White
        }
    }
} else {
    Write-Host "⚠️  MySQL client not found. Cannot test connection." -ForegroundColor Yellow
}

# Step 6: Check Database
Write-Host "`n[6/6] Checking Database..." -ForegroundColor Yellow
if ($mysqlExe -and (Test-Path $mysqlExe)) {
    $dbCheck = "SHOW DATABASES LIKE 'advising_office_hours';" | & $mysqlExe -u root -p123456 2>&1
    if ($LASTEXITCODE -eq 0 -and $dbCheck -like "*advising_office_hours*") {
        Write-Host "✅ Database 'advising_office_hours' EXISTS" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Database 'advising_office_hours' NOT FOUND" -ForegroundColor Yellow
        Write-Host "It will be created automatically when Spring Boot starts." -ForegroundColor Cyan
    }
}

# Summary
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  SUMMARY" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$serviceStatus = $services | Where-Object {$_.Name -eq "MySQL80"} | Select-Object -First 1
if ($serviceStatus -and $serviceStatus.Status -eq 'Running') {
    Write-Host "✅ MySQL Service: RUNNING" -ForegroundColor Green
} else {
    Write-Host "❌ MySQL Service: STOPPED" -ForegroundColor Red
    Write-Host "`n🔧 QUICK FIX:" -ForegroundColor Yellow
    Write-Host "Run this command as Administrator:" -ForegroundColor White
    Write-Host "  Start-Service MySQL80" -ForegroundColor Cyan
    Write-Host "`nOr use Services GUI:" -ForegroundColor White
    Write-Host "  Win+R -> services.msc -> Find MySQL80 -> Start" -ForegroundColor Cyan
}

if ($mysqlPath) {
    Write-Host "✅ MySQL Installation: FOUND" -ForegroundColor Green
} else {
    Write-Host "❌ MySQL Installation: NOT FOUND" -ForegroundColor Red
}

if ($portCheck) {
    Write-Host "✅ Port 3306: OPEN" -ForegroundColor Green
} else {
    Write-Host "❌ Port 3306: CLOSED" -ForegroundColor Red
}

Write-Host "`n========================================" -ForegroundColor Cyan

