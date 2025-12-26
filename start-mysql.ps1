# Start MySQL Service Script
Write-Host "=== Starting MySQL Service ===" -ForegroundColor Cyan

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "WARNING: Not running as Administrator. Some commands may fail." -ForegroundColor Yellow
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
}

# Try to find MySQL service
$mysqlService = Get-Service -Name "MySQL80" -ErrorAction SilentlyContinue

if (-not $mysqlService) {
    Write-Host "MySQL80 service not found. Searching for MySQL services..." -ForegroundColor Yellow
    $allServices = Get-Service | Where-Object {$_.Name -like "*mysql*" -or $_.DisplayName -like "*mysql*"}
    if ($allServices) {
        Write-Host "Found MySQL services:" -ForegroundColor Green
        $allServices | Format-Table Name, DisplayName, Status
        $mysqlService = $allServices[0]
    } else {
        Write-Host "ERROR: No MySQL service found!" -ForegroundColor Red
        Write-Host "Please install MySQL or check if it's installed correctly." -ForegroundColor Red
        exit 1
    }
}

Write-Host "`nMySQL Service: $($mysqlService.Name)" -ForegroundColor Cyan
Write-Host "Current Status: $($mysqlService.Status)" -ForegroundColor Yellow

if ($mysqlService.Status -eq 'Running') {
    Write-Host "MySQL is already running!" -ForegroundColor Green
} else {
    Write-Host "Starting MySQL service..." -ForegroundColor Yellow
    try {
        Start-Service -Name $mysqlService.Name
        Start-Sleep -Seconds 5
        
        $mysqlService.Refresh()
        if ($mysqlService.Status -eq 'Running') {
            Write-Host "SUCCESS: MySQL service started!" -ForegroundColor Green
        } else {
            Write-Host "WARNING: Service may still be starting. Waiting 5 more seconds..." -ForegroundColor Yellow
            Start-Sleep -Seconds 5
            $mysqlService.Refresh()
            if ($mysqlService.Status -eq 'Running') {
                Write-Host "SUCCESS: MySQL service is now running!" -ForegroundColor Green
            } else {
                Write-Host "ERROR: Failed to start MySQL service." -ForegroundColor Red
                Write-Host "Status: $($mysqlService.Status)" -ForegroundColor Red
                Write-Host "`nTry these steps:" -ForegroundColor Yellow
                Write-Host "1. Open Services (Win+R, type: services.msc)" -ForegroundColor White
                Write-Host "2. Find MySQL80 service" -ForegroundColor White
                Write-Host "3. Right-click and select Start" -ForegroundColor White
                Write-Host "4. Check the error message if it fails" -ForegroundColor White
                exit 1
            }
        }
    } catch {
        Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "`nTry starting MySQL manually:" -ForegroundColor Yellow
        Write-Host "1. Open Services (Win+R, type: services.msc)" -ForegroundColor White
        Write-Host "2. Find MySQL80" -ForegroundColor White
        Write-Host "3. Right-click -> Start" -ForegroundColor White
        exit 1
    }
}

# Test connection
Write-Host "`n=== Testing MySQL Connection ===" -ForegroundColor Cyan
$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
if (-not (Test-Path $mysqlExe)) {
    $mysqlExe = (Get-Command mysql -ErrorAction SilentlyContinue).Source
}

if ($mysqlExe) {
    Write-Host "Testing connection..." -ForegroundColor Yellow
    $testResult = "SELECT 'Connection OK!' AS Status;" | & $mysqlExe -u root -p123456 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "SUCCESS: MySQL connection works!" -ForegroundColor Green
        Write-Host $testResult
    } else {
        Write-Host "Connection test failed. Output:" -ForegroundColor Yellow
        Write-Host $testResult
        Write-Host "`nMySQL service is running but connection failed." -ForegroundColor Yellow
        Write-Host "This might be a password issue. Run the fix-mysql.ps1 script." -ForegroundColor Yellow
    }
} else {
    Write-Host "MySQL client not found in PATH." -ForegroundColor Yellow
    Write-Host "But MySQL service is running, so you can use MySQL Workbench or other tools." -ForegroundColor Green
}

Write-Host "`n=== Done ===" -ForegroundColor Cyan

