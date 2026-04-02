# MySQL Password Reset Helper for Windows
# This script helps reset the MySQL root password if you forgot it

Write-Host "================================" -ForegroundColor Yellow
Write-Host "MySQL Password Reset Helper" -ForegroundColor Yellow
Write-Host "================================" -ForegroundColor Yellow
Write-Host ""

# Option 1: Stop MySQL Service
Write-Host "Step 1: Stopping MySQL service..." -ForegroundColor Cyan
net stop MySQL80
Start-Sleep -Seconds 2

# Option 2: Start MySQL with skip-grant-tables
Write-Host "`nStep 2: Starting MySQL without authentication..." -ForegroundColor Cyan
Write-Host "⚠️  Starting mysqld with --skip-grant-tables flag" -ForegroundColor Yellow
Start-Process -FilePath "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe" -ArgumentList '--skip-grant-tables' -NoNewWindow
Start-Sleep -Seconds 3

# Option 3: Connect and reset password
Write-Host "`nStep 3: Resetting root password..." -ForegroundColor Cyan
$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

# Create SQL commands
$sqlCommands = "FLUSH PRIVILEGES; ALTER USER 'root'@'localhost' IDENTIFIED BY 'root'; FLUSH PRIVILEGES;"

# Try to connect
& $mysqlPath -u root -e $sqlCommands

Write-Host "`nStep 4: Stopping MySQL..." -ForegroundColor Cyan
Start-Sleep -Seconds 1
Get-Process mysqld* | Stop-Process -Force 2>$null

Write-Host "`nStep 5: Starting MySQL service normally..." -ForegroundColor Cyan
Start-Sleep -Seconds 2
net start MySQL80

Write-Host "`n✅ Password reset complete!" -ForegroundColor Green
Write-Host "✅ Root password is now: 'root'" -ForegroundColor Green
Write-Host "`nTry connecting with:" -ForegroundColor Cyan
Write-Host "mysql -u root -proot -h localhost" -ForegroundColor White
