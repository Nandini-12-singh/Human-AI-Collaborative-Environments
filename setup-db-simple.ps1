Write-Host "=== Database Setup ===" -ForegroundColor Cyan
Write-Host ""

$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

if (-not (Test-Path $mysqlPath)) {
    Write-Host "MySQL not found. Please install MySQL or update the path." -ForegroundColor Red
    exit 1
}

$password = Read-Host "Enter MySQL root password (or press Enter if none)"

if ($password) {
    $env:MYSQL_PWD = $password
}

Write-Host "Creating database..." -ForegroundColor Yellow
& $mysqlPath -u root -e "CREATE DATABASE IF NOT EXISTS meeting_evaluator;"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Failed. Check your password." -ForegroundColor Red
    exit 1
}

Write-Host "Loading schema..." -ForegroundColor Yellow
Get-Content "database\setup.sql" | & $mysqlPath -u root meeting_evaluator

Write-Host "Loading data..." -ForegroundColor Yellow
Get-Content "database\seed.sql" | & $mysqlPath -u root meeting_evaluator

Write-Host "Updating .env.local..." -ForegroundColor Yellow
@"
DATABASE_HOST=localhost
DATABASE_USER=root
DATABASE_PASSWORD=$password
DATABASE_NAME=meeting_evaluator
OPENAI_API_KEY=mock-key-not-needed
"@ | Set-Content ".env.local"

Write-Host ""
Write-Host "Setup complete! Visit http://localhost:3000" -ForegroundColor Green

$env:MYSQL_PWD = ""
