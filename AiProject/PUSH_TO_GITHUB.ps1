# ?? PUSH TO GITHUB - AUTOMATED SCRIPT

Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Cyan
Write-Host "?          PUSH TO GITHUB - SETUP WIZARD                    ?" -ForegroundColor Cyan
Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Cyan
Write-Host ""

# Step 1: Get GitHub username
Write-Host "Step 1: GitHub Repository Setup" -ForegroundColor Yellow
Write-Host ""
$username = Read-Host "Enter your GitHub username"
$repoName = Read-Host "Enter repository name (default: expense-claim-portal)" 
if ([string]::IsNullOrWhiteSpace($repoName)) {
    $repoName = "expense-claim-portal"
}

Write-Host ""
Write-Host "Repository URL will be: https://github.com/$username/$repoName" -ForegroundColor Cyan
Write-Host ""
$confirm = Read-Host "Is this correct? (y/n)"

if ($confirm -ne 'y' -and $confirm -ne 'Y') {
    Write-Host "Setup cancelled. Please run the script again." -ForegroundColor Red
    exit
}

# Step 2: Check if git is initialized
Write-Host ""
Write-Host "Step 2: Initializing Git Repository..." -ForegroundColor Yellow

if (Test-Path ".git") {
    Write-Host "??  Git already initialized in this directory." -ForegroundColor Yellow
    $reinit = Read-Host "Reinitialize? This will reset git history (y/n)"
    if ($reinit -eq 'y' -or $reinit -eq 'Y') {
        Remove-Item -Recurse -Force .git
        git init
        Write-Host "? Git reinitialized" -ForegroundColor Green
    }
} else {
    git init
    Write-Host "? Git initialized" -ForegroundColor Green
}

# Step 3: Check for .gitignore
Write-Host ""
Write-Host "Step 3: Checking .gitignore..." -ForegroundColor Yellow
if (Test-Path ".gitignore") {
    Write-Host "? .gitignore found" -ForegroundColor Green
} else {
    Write-Host "??  .gitignore not found. Please create one!" -ForegroundColor Yellow
}

# Step 4: Add all files
Write-Host ""
Write-Host "Step 4: Adding files to git..." -ForegroundColor Yellow
git add .
Write-Host "? Files staged" -ForegroundColor Green

# Step 5: Create commit
Write-Host ""
Write-Host "Step 5: Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Full-stack Expense Claim Portal - .NET 8 + Angular"
Write-Host "? Commit created" -ForegroundColor Green

# Step 6: Add remote
Write-Host ""
Write-Host "Step 6: Adding remote repository..." -ForegroundColor Yellow
$remoteUrl = "https://github.com/$username/$repoName.git"

# Remove existing origin if exists
git remote remove origin 2>$null

git remote add origin $remoteUrl
Write-Host "? Remote added: $remoteUrl" -ForegroundColor Green

# Step 7: Rename branch to main
Write-Host ""
Write-Host "Step 7: Setting main branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "? Branch set to 'main'" -ForegroundColor Green

# Step 8: Push to GitHub
Write-Host ""
Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Green
Write-Host "?                  READY TO PUSH!                            ?" -ForegroundColor Green
Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Green
Write-Host ""
Write-Host "??  IMPORTANT: Before pushing, make sure you've created the repository on GitHub!" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Go to: https://github.com/new" -ForegroundColor Cyan
Write-Host "2. Repository name: $repoName" -ForegroundColor Cyan
Write-Host "3. Leave all checkboxes UNCHECKED (don't initialize)" -ForegroundColor Cyan
Write-Host "4. Click 'Create repository'" -ForegroundColor Cyan
Write-Host ""

$readyToPush = Read-Host "Have you created the repository on GitHub? (y/n)"

if ($readyToPush -eq 'y' -or $readyToPush -eq 'Y') {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    Write-Host "You will be prompted for authentication..." -ForegroundColor Cyan
    Write-Host ""
    
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Green
        Write-Host "?              SUCCESS! PROJECT UPLOADED! ??                ?" -ForegroundColor Green
        Write-Host "??????????????????????????????????????????????????????????????" -ForegroundColor Green
        Write-Host ""
        Write-Host "Your project is now on GitHub:" -ForegroundColor Green
        Write-Host "https://github.com/$username/$repoName" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Next steps:" -ForegroundColor Yellow
        Write-Host "1. Visit your repository and add topics/tags" -ForegroundColor White
        Write-Host "2. Add screenshots (optional)" -ForegroundColor White
        Write-Host "3. Star your own repo! ?" -ForegroundColor White
        Write-Host "4. Share it on LinkedIn/Portfolio" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "? Push failed. Common issues:" -ForegroundColor Red
        Write-Host "1. Repository doesn't exist on GitHub" -ForegroundColor Yellow
        Write-Host "2. Authentication failed (use Personal Access Token, not password)" -ForegroundColor Yellow
        Write-Host "3. Network issues" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Create token at: https://github.com/settings/tokens" -ForegroundColor Cyan
        Write-Host ""
    }
} else {
    Write-Host ""
    Write-Host "No problem! When you're ready, run:" -ForegroundColor Yellow
    Write-Host "git push -u origin main" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host ""
Write-Host "For detailed instructions, see: PUSH_TO_GITHUB.md" -ForegroundColor Cyan
Write-Host ""
