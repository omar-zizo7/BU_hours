# MySQL Fix Script for Windows
# Run as Administrator

Write-Host "=== Step 1: Check MySQL80 Service ===" -ForegroundColor Cyan
$service = Get-Service MySQL80 -ErrorAction SilentlyContinue
if ($service) {
    Write-Host "Service found. Status: $($service.Status)" -ForegroundColor Yellow
    if ($service.Status -ne 'Running') {
        Write-Host "Starting MySQL80 service..." -ForegroundColor Yellow
        Start-Service MySQL80
        Start-Sleep -Seconds 3
    }
} else {
    Write-Host "MySQL80 service not found. Checking alternative names..." -ForegroundColor Red
    Get-Service | Where-Object {$_.Name -like "*mysql*"} | Select-Object Name, Status
}

Write-Host "`n=== Step 2: Find MySQL Installation ===" -ForegroundColor Cyan
$mysqlPaths = @(
    "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe",
    "C:\Program Files (x86)\MySQL\MySQL Server 8.0\bin\mysqld.exe",
    "C:\mysql\bin\mysqld.exe"
)

$mysqlPath = $null
foreach ($path in $mysqlPaths) {
    if (Test-Path $path) {
        $mysqlPath = $path
        Write-Host "MySQL found at: $path" -ForegroundColor Green
        break
    }
}

if (-not $mysqlPath) {
    Write-Host "MySQL not found in standard locations. Searching..." -ForegroundColor Red
    $mysqlPath = (Get-Command mysqld -ErrorAction SilentlyContinue).Source
    if ($mysqlPath) {
        Write-Host "MySQL found at: $mysqlPath" -ForegroundColor Green
    } else {
        Write-Host "ERROR: MySQL not found. Please install MySQL first." -ForegroundColor Red
        exit 1
    }
}

$mysqlBinDir = Split-Path $mysqlPath
$mysqlExe = Join-Path $mysqlBinDir "mysql.exe"
$mysqlDataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"

Write-Host "`n=== Step 3: Check Data Directory ===" -ForegroundColor Cyan
if (-not (Test-Path $mysqlDataDir)) {
    Write-Host "Data directory not found. Creating and initializing..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $mysqlDataDir -Force | Out-Null
    Write-Host "Initializing MySQL data directory (insecure mode)..." -ForegroundColor Yellow
    & $mysqlPath --initialize-insecure --datadir=$mysqlDataDir
    Write-Host "Data directory initialized." -ForegroundColor Green
} else {
    Write-Host "Data directory exists: $mysqlDataDir" -ForegroundColor Green
}

Write-Host "`n=== Step 4: Stop MySQL Service ===" -ForegroundColor Cyan
Stop-Service MySQL80 -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

Write-Host "`n=== Step 5: Start MySQL in Skip Grant Tables Mode ===" -ForegroundColor Cyan
Write-Host "Starting MySQL without grant tables (background process)..." -ForegroundColor Yellow
$process = Start-Process -FilePath $mysqlPath -ArgumentList "--skip-grant-tables --datadir=$mysqlDataDir" -PassThru -WindowStyle Hidden
Start-Sleep -Seconds 5

Write-Host "`n=== Step 6: Reset Root Password ===" -ForegroundColor Cyan
Write-Host "Connecting to MySQL and resetting password..." -ForegroundColor Yellow

$resetScript = @"
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';
FLUSH PRIVILEGES;
"@

$resetScript | & $mysqlExe -u root
if ($LASTEXITCODE -eq 0) {
    Write-Host "Password reset successful!" -ForegroundColor Green
} else {
    Write-Host "Password reset failed. Trying alternative method..." -ForegroundColor Yellow
    $resetScript2 = @"
USE mysql;
UPDATE user SET authentication_string='' WHERE User='root';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';
FLUSH PRIVILEGES;
"@
    $resetScript2 | & $mysqlExe -u root
}

Write-Host "`n=== Step 7: Stop MySQL Process ===" -ForegroundColor Cyan
Stop-Process -Id $process.Id -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

Write-Host "`n=== Step 8: Start MySQL Service Normally ===" -ForegroundColor Cyan
Start-Service MySQL80
Start-Sleep -Seconds 3

Write-Host "`n=== Step 9: Test Login ===" -ForegroundColor Cyan
$testScript = "SELECT 'Connection successful!' AS Status;"
$testResult = $testScript | & $mysqlExe -u root -p123456 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: MySQL login works with password 123456!" -ForegroundColor Green
    Write-Host "`nYou can now login with: mysql -u root -p123456" -ForegroundColor Green
} else {
    Write-Host "Login test failed. Output:" -ForegroundColor Red
    Write-Host $testResult
    Write-Host "`nTrying manual password reset..." -ForegroundColor Yellow
    Write-Host "Run these commands manually:" -ForegroundColor Cyan
    Write-Host "1. Stop MySQL service: Stop-Service MySQL80" -ForegroundColor White
    Write-Host "2. Start MySQL: mysqld --skip-grant-tables" -ForegroundColor White
    Write-Host "3. In another terminal: mysql -u root" -ForegroundColor White
    Write-Host "4. Run: ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';" -ForegroundColor White
    Write-Host "5. Run: FLUSH PRIVILEGES;" -ForegroundColor White
    Write-Host "6. Restart MySQL service" -ForegroundColor White
}

Write-Host "`n=== Fix Complete ===" -ForegroundColor Cyan

