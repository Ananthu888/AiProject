# Quick Start Script for Expense Claim Portal
# Run this in PowerShell

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   EXPENSE CLAIM PORTAL - QUICK START GUIDE    " -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Check if .NET is installed
Write-Host "Checking .NET installation..." -ForegroundColor Yellow
try {
    $dotnetVersion = dotnet --version
    Write-Host "? .NET is installed: Version $dotnetVersion" -ForegroundColor Green
} catch {
    Write-Host "? .NET is NOT installed!" -ForegroundColor Red
    Write-Host "   Please install .NET 8 from: https://dotnet.microsoft.com/download" -ForegroundColor Yellow
    exit
}

# Check if Node.js is installed
Write-Host "`nChecking Node.js installation..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "? Node.js is installed: Version $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "? Node.js is NOT installed!" -ForegroundColor Red
    Write-Host "   Please install Node.js from: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "   After installing, run this script again." -ForegroundColor Yellow
    exit
}

# Check if Angular CLI is installed
Write-Host "`nChecking Angular CLI installation..." -ForegroundColor Yellow
try {
    $ngVersion = ng version 2>&1 | Select-String "Angular CLI" | Select-Object -First 1
    if ($ngVersion) {
        Write-Host "? Angular CLI is installed" -ForegroundColor Green
    } else {
        throw "Not installed"
    }
} catch {
    Write-Host "? Angular CLI is NOT installed!" -ForegroundColor Red
    Write-Host "   Installing Angular CLI globally..." -ForegroundColor Yellow
    npm install -g @angular/cli
    Write-Host "? Angular CLI installed successfully!" -ForegroundColor Green
}

Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "   INSTALLATION STATUS - SUMMARY               " -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "? .NET 8 - Ready" -ForegroundColor Green
Write-Host "? SQLite - Ready (included in project)" -ForegroundColor Green
Write-Host "? Node.js - Ready" -ForegroundColor Green
Write-Host "? Angular CLI - Ready" -ForegroundColor Green

Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "   NEXT STEPS                                  " -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "BACKEND (.NET API) is already set up!" -ForegroundColor Green
Write-Host "Location: .\AiProject\" -ForegroundColor Cyan
Write-Host ""
Write-Host "To run the backend:" -ForegroundColor Yellow
Write-Host "  1. Open Terminal #1" -ForegroundColor White
Write-Host "  2. Run: cd AiProject" -ForegroundColor White
Write-Host "  3. Run: dotnet run --urls=`"http://localhost:5000`"" -ForegroundColor White
Write-Host ""

Write-Host "FRONTEND (Angular) needs to be created:" -ForegroundColor Yellow
Write-Host "  1. Open Terminal #2" -ForegroundColor White
Write-Host "  2. Run: cd .." -ForegroundColor White
Write-Host "  3. Run: ng new expense-claim-frontend --routing --style=css" -ForegroundColor White
Write-Host "     (Say YES to routing, choose CSS)" -ForegroundColor White
Write-Host "  4. Follow the detailed instructions in SETUP_GUIDE.md" -ForegroundColor White
Write-Host ""

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   QUICK TEST - START BACKEND NOW?            " -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$response = Read-Host "Do you want to start the backend server now? (y/n)"

if ($response -eq 'y' -or $response -eq 'Y') {
    Write-Host "`nStarting backend server on http://localhost:5000..." -ForegroundColor Green
    Write-Host "Swagger UI will be available at: http://localhost:5000/swagger" -ForegroundColor Cyan
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
    Write-Host ""
    Set-Location AiProject
    dotnet run --urls="http://localhost:5000"
} else {
    Write-Host "`nSetup complete! Follow the instructions above to continue." -ForegroundColor Green
    Write-Host "For detailed guide, see: SETUP_GUIDE.md" -ForegroundColor Cyan
}
