# MySQL Fix Steps - Execute in PowerShell (Run as Administrator)

## Step 1: Check MySQL Service Status
```powershell
Get-Service MySQL80
```

## Step 2: Stop MySQL Service
```powershell
Stop-Service MySQL80 -Force
```

## Step 3: Find MySQL Installation Path
```powershell
$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe"
if (-not (Test-Path $mysqlPath)) {
    $mysqlPath = (Get-Command mysqld).Source
}
$mysqlPath
```

## Step 4: Check/Create Data Directory
```powershell
$dataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"
if (-not (Test-Path $dataDir)) {
    New-Item -ItemType Directory -Path $dataDir -Force
    & $mysqlPath --initialize-insecure --datadir=$dataDir
}
```

## Step 5: Start MySQL Without Grant Tables (Background)
```powershell
$mysqlBin = Split-Path $mysqlPath
$process = Start-Process -FilePath $mysqlPath -ArgumentList "--skip-grant-tables --datadir=$dataDir" -PassThru -WindowStyle Hidden
Start-Sleep -Seconds 5
```

## Step 6: Reset Root Password
```powershell
$mysqlExe = Join-Path $mysqlBin "mysql.exe"
"ALTER USER 'root'@'localhost' IDENTIFIED BY '123456'; FLUSH PRIVILEGES;" | & $mysqlExe -u root
```

## Step 7: Stop MySQL Process
```powershell
Stop-Process -Id $process.Id -Force
Start-Sleep -Seconds 2
```

## Step 8: Start MySQL Service
```powershell
Start-Service MySQL80
Start-Sleep -Seconds 3
```

## Step 9: Test Login
```powershell
$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
"SELECT 'Success!' AS Status;" | & $mysqlExe -u root -p123456
```

## Step 10: Create Database
```powershell
"CREATE DATABASE IF NOT EXISTS advising_office_hours;" | & $mysqlExe -u root -p123456
```

---

## Quick One-Liner Fix (If Above Fails)

```powershell
Stop-Service MySQL80 -Force; Start-Process "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe" -ArgumentList "--skip-grant-tables" -WindowStyle Hidden; Start-Sleep 5; "ALTER USER 'root'@'localhost' IDENTIFIED BY '123456'; FLUSH PRIVILEGES;" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root; Get-Process mysqld | Stop-Process -Force; Start-Service MySQL80
```

