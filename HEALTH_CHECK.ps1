$ErrorActionPreference = "Stop"

Write-Host "Checking System Health..." -ForegroundColor Cyan

# Check Backend Database Connection
Write-Host "`nChecking DB Connection..."
try {
    # Simple TCP check to MySQL port
    $tcp = New-Object System.Net.Sockets.TcpClient
    $tcp.Connect("localhost", 3306)
    $tcp.Close()
    Write-Host "✅ MySQL Database is reachable on port 3306" -ForegroundColor Green
} catch {
    Write-Host "❌ MySQL Database is NOT reachable. Is it running?" -ForegroundColor Red
}

# Check Backend API
Write-Host "`nChecking Backend API..."
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080/actuator/health" -Method Get -ErrorAction SilentlyContinue
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Backend API is HEALTHY (Actuator)" -ForegroundColor Green
    } else {
        Write-Host "⚠️ Backend API responded with $($response.StatusCode)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "⚠️ Backend API Actuator not reachable (could be secured or down). Trying public endpoint..."
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:8080/api/advisors" -Method Get
        Write-Host "✅ Backend API is RESPONDING" -ForegroundColor Green
    } catch {
         Write-Host "❌ Backend API is NOT responding on port 8080" -ForegroundColor Red
    }
}

Write-Host "`nHealth Check Complete."
