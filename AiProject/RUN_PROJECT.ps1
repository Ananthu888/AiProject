# EXPENSE CLAIM PORTAL - AUTO START

Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Cyan
Write-Host "?        EXPENSE CLAIM PORTAL - AUTOMATIC START            ?" -ForegroundColor Cyan
Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Cyan
Write-Host ""

$backendPath = "C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\server\AiProject\AiProject"
$frontendPath = "C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\server\expense-claim-frontend"

# Step 1: Install Frontend Dependencies
Write-Host "?? Step 1: Installing Angular dependencies..." -ForegroundColor Yellow
Set-Location $frontendPath
npm install
if ($LASTEXITCODE -eq 0) {
    Write-Host "? Dependencies installed successfully!" -ForegroundColor Green
} else {
    Write-Host "? Failed to install dependencies. Please run 'npm install' manually." -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Green
Write-Host "?              PROJECT SETUP COMPLETE! ?                    ?" -ForegroundColor Green
Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Green
Write-Host ""

Write-Host "?? READY TO START!" -ForegroundColor Cyan
Write-Host ""
Write-Host "To run the application, you need TWO terminals:" -ForegroundColor Yellow
Write-Host ""
Write-Host "TERMINAL 1 (Backend):" -ForegroundColor Cyan
Write-Host "  cd $backendPath" -ForegroundColor White
Write-Host "  dotnet run --urls=`"http://localhost:5000`"" -ForegroundColor White
Write-Host ""
Write-Host "TERMINAL 2 (Frontend):" -ForegroundColor Cyan
Write-Host "  cd $frontendPath" -ForegroundColor White
Write-Host "  npm start" -ForegroundColor White
Write-Host ""
Write-Host "Then open: http://localhost:4200" -ForegroundColor Green
Write-Host ""

$startNow = Read-Host "Do you want to start BOTH servers now? (y/n)"

if ($startNow -eq 'y' -or $startNow -eq 'Y') {
    Write-Host ""
    Write-Host "?? Starting Backend..." -ForegroundColor Green
    
    # Start backend in new window
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$backendPath'; dotnet run --urls='http://localhost:5000'"
    
    Start-Sleep -Seconds 3
    
    Write-Host "?? Starting Frontend..." -ForegroundColor Green
    
    # Start frontend in new window
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$frontendPath'; npm start"
    
    Start-Sleep -Seconds 2
    
    Write-Host ""
    Write-Host "? Both servers are starting in separate windows!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Backend: http://localhost:5000/swagger" -ForegroundColor Cyan
    Write-Host "Frontend: http://localhost:4200" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Wait about 30 seconds for everything to load, then open your browser!" -ForegroundColor Yellow
    
} else {
    Write-Host ""
    Write-Host "?? No problem! Use the commands above to start manually." -ForegroundColor Yellow
}
