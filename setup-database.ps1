# Database Setup Script for Meeting Summarization Evaluator
# Run this script to set up the MySQL database

Write-Host "=== Meeting Summarization Evaluator - Database Setup ===" -ForegroundColor Cyan
Write-Host ""

# MySQL path
$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

# Check if MySQL exists
if (-not (Test-Path $mysqlPath)) {
    Write-Host "ERROR: MySQL not found at $mysqlPath" -ForegroundColor Red
    Write-Host "Please update the path in this script or install MySQL" -ForegroundColor Yellow
    exit 1
}

Write-Host "MySQL found at: $mysqlPath" -ForegroundColor Green
Write-Host ""

# Prompt for password
$password = Read-Host "Enter MySQL root password (press Enter if no password)" -AsSecureString
$BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($password)
$plainPassword = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)

Write-Host ""
Write-Host "Step 1: Creating database..." -ForegroundColor Yellow

# Set password environment variable
if ($plainPassword) {
    $env:MYSQL_PWD = $plainPassword
}

# Create database
$createDbResult = & $mysqlPath -u root -e "CREATE DATABASE IF NOT EXISTS meeting_evaluator;" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Database created successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to create database" -ForegroundColor Red
    Write-Host $createDbResult
    exit 1
}

Write-Host ""
Write-Host "Step 2: Creating tables and indexes..." -ForegroundColor Yellow

# Run setup.sql
Get-Content "database\setup.sql" | & $mysqlPath -u root meeting_evaluator 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Tables and indexes created successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to create tables" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 3: Loading seed data..." -ForegroundColor Yellow

# Run seed.sql
Get-Content "database\seed.sql" | & $mysqlPath -u root meeting_evaluator 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Seed data loaded successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to load seed data" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 4: Updating .env.local..." -ForegroundColor Yellow

# Update .env.local with password
$envContent = @"
DATABASE_HOST=localhost
DATABASE_USER=root
DATABASE_PASSWORD=$plainPassword
DATABASE_NAME=meeting_evaluator
OPENAI_API_KEY=mock-key-not-needed
"@

$envContent | Out-File -FilePath ".env.local" -Encoding UTF8 -NoNewline

Write-Host "✓ Environment file updated" -ForegroundColor Green

Write-Host ""
Write-Host "=== Setup Complete! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Database 'meeting_evaluator' is ready with:" -ForegroundColor Cyan
Write-Host "  • 7 users" -ForegroundColor White
Write-Host "  • 8 meetings with realistic transcripts" -ForegroundColor White
Write-Host "  • 8 AI-generated summaries" -ForegroundColor White
Write-Host "  • 30+ ratings" -ForegroundColor White
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. The dev server should auto-reload" -ForegroundColor White
Write-Host "  2. Visit http://localhost:3000" -ForegroundColor White
Write-Host "  3. Explore the app!" -ForegroundColor White
Write-Host ""

# Clear password from environment
$env:MYSQL_PWD = ""
