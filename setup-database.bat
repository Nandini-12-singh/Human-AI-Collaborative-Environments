@echo off
REM Database Setup Script for Meeting Summarization Evaluator

echo === Meeting Summarization Evaluator - Database Setup ===
echo.

set MYSQL_PATH="C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

REM Check if MySQL exists
if not exist %MYSQL_PATH% (
    echo ERROR: MySQL not found at %MYSQL_PATH%
    echo Please update the path in this script or install MySQL
    pause
    exit /b 1
)

echo MySQL found!
echo.

set /p MYSQL_PASSWORD="Enter MySQL root password (press Enter if no password): "

echo.
echo Step 1: Creating database...
%MYSQL_PATH% -u root -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS meeting_evaluator;"

if %ERRORLEVEL% NEQ 0 (
    echo Failed to create database. Please check your password.
    pause
    exit /b 1
)

echo Database created successfully!
echo.

echo Step 2: Creating tables and indexes...
%MYSQL_PATH% -u root -p%MYSQL_PASSWORD% meeting_evaluator < database\setup.sql

if %ERRORLEVEL% NEQ 0 (
    echo Failed to create tables
    pause
    exit /b 1
)

echo Tables created successfully!
echo.

echo Step 3: Loading seed data...
%MYSQL_PATH% -u root -p%MYSQL_PASSWORD% meeting_evaluator < database\seed.sql

if %ERRORLEVEL% NEQ 0 (
    echo Failed to load seed data
    pause
    exit /b 1
)

echo Seed data loaded successfully!
echo.

echo Step 4: Updating .env.local...
(
echo DATABASE_HOST=localhost
echo DATABASE_USER=root
echo DATABASE_PASSWORD=%MYSQL_PASSWORD%
echo DATABASE_NAME=meeting_evaluator
echo OPENAI_API_KEY=mock-key-not-needed
) > .env.local

echo Environment file updated!
echo.

echo === Setup Complete! ===
echo.
echo Database 'meeting_evaluator' is ready with:
echo   - 7 users
echo   - 8 meetings with realistic transcripts
echo   - 8 AI-generated summaries
echo   - 30+ ratings
echo.
echo Visit http://localhost:3000 to explore the app!
echo.
pause
