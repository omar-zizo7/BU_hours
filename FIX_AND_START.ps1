
# Script to Fix Database and Start Backend
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  FIXING AND STARTING SYSTEM" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# 1. Create Database if strictly needed
Write-Host "`n[1/3] Checking/Creating Database..." -ForegroundColor Yellow
$mysqlPath = (Get-Command mysql -ErrorAction SilentlyContinue).Source
if (-not $mysqlPath) {
    # Try common paths
    $paths = @(
        "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe",
        "C:\Program Files (x86)\MySQL\MySQL Server 8.0\bin\mysql.exe",
        "C:\xampp\mysql\bin\mysql.exe"
    )
    foreach ($p in $paths) {
        if (Test-Path $p) { $mysqlPath = $p; break }
    }
}

if ($mysqlPath) {
    & $mysqlPath -u root -p123456 -e "CREATE DATABASE IF NOT EXISTS advising_office_hours;" 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Database 'advising_office_hours' ready." -ForegroundColor Green
    } else {
        Write-Host "⚠️  Could not create database automatically. Spring Boot might do it." -ForegroundColor Yellow
    }
} else {
    Write-Host "⚠️  MySQL client not found. Skipping manual DB creation." -ForegroundColor Yellow
}

# 2. Build Backend
Write-Host "`n[2/3] Rebuilding Backend..." -ForegroundColor Yellow
Set-Location backend

# Fix Windows encoding issue for Maven
$env:MAVEN_OPTS = "-Dfile.encoding=UTF-8"

call mvn clean install -DskipTests
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Build Failed!" -ForegroundColor Red
    pause
    exit
}
Write-Host "✅ Build Success!" -ForegroundColor Green

# 3. Run Backend
Write-Host "`n[3/3] Starting Backend Server..." -ForegroundColor Yellow
Write-Host "The server will start on http://localhost:8080" -ForegroundColor Cyan
Write-Host "Keep this window OPEN." -ForegroundColor Cyan
write-host ""

call mvn spring-boot:run
