# PowerShell Script to Open MySQL Workbench GUI
# فتح MySQL Workbench من PowerShell

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "  MySQL Workbench GUI Launcher" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# Check if MySQL service is running
Write-Host "[1/3] Checking MySQL Service..." -ForegroundColor Yellow
$mysqlService = Get-Service -Name "MySQL80" -ErrorAction SilentlyContinue

if ($mysqlService -eq $null) {
    Write-Host "[ERROR] MySQL80 service not found!" -ForegroundColor Red
    Write-Host "Please install MySQL first." -ForegroundColor Red
    exit 1
}

if ($mysqlService.Status -ne "Running") {
    Write-Host "[WARN] MySQL service is not running. Starting..." -ForegroundColor Yellow
    Start-Service -Name "MySQL80"
    Start-Sleep -Seconds 3
    
    if ((Get-Service -Name "MySQL80").Status -eq "Running") {
        Write-Host "[OK] MySQL service started successfully" -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Failed to start MySQL service" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "[OK] MySQL service is running" -ForegroundColor Green
}

# Find MySQL Workbench installation
Write-Host ""
Write-Host "[2/3] Looking for MySQL Workbench..." -ForegroundColor Yellow

$workbenchPaths = @(
    "C:\Program Files\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe",
    "C:\Program Files (x86)\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe",
    "${env:ProgramFiles}\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe",
    "${env:ProgramFiles(x86)}\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe"
)

$workbenchPath = $null
foreach ($path in $workbenchPaths) {
    if (Test-Path $path) {
        $workbenchPath = $path
        break
    }
}

if ($workbenchPath -eq $null) {
    Write-Host "[ERROR] MySQL Workbench not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install MySQL Workbench from:" -ForegroundColor Yellow
    Write-Host "https://dev.mysql.com/downloads/workbench/" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Or use MySQL Command Line:" -ForegroundColor Yellow
    Write-Host "mysql -u root -p123456" -ForegroundColor Cyan
    exit 1
}

Write-Host "[OK] MySQL Workbench found at: $workbenchPath" -ForegroundColor Green

# Open MySQL Workbench
Write-Host ""
Write-Host "[3/3] Opening MySQL Workbench..." -ForegroundColor Yellow

try {
    Start-Process -FilePath $workbenchPath
    Write-Host "[OK] MySQL Workbench opened successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "===============================================" -ForegroundColor Cyan
    Write-Host "  Connection Details:" -ForegroundColor Cyan
    Write-Host "===============================================" -ForegroundColor Cyan
    Write-Host "Host:     localhost" -ForegroundColor White
    Write-Host "Port:     3306" -ForegroundColor White
    Write-Host "Username: root" -ForegroundColor White
    Write-Host "Password: 123456" -ForegroundColor White
    Write-Host "Database: advising_office_hours" -ForegroundColor White
    Write-Host "===============================================" -ForegroundColor Cyan
} catch {
    Write-Host "[ERROR] Failed to open MySQL Workbench: $_" -ForegroundColor Red
    exit 1
}

