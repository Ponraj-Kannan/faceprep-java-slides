# FACEPrep Java Slides - Deployment Helper Script
# This script helps you prepare your project for Vercel deployment

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "FACEPrep Java Slides - Deployment Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
Write-Host "Checking prerequisites..." -ForegroundColor Yellow
$gitInstalled = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitInstalled) {
    Write-Host "❌ Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ Git is installed" -ForegroundColor Green

# Check if Node.js is installed
$nodeInstalled = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeInstalled) {
    Write-Host "❌ Node.js is not installed!" -ForegroundColor Red
    Write-Host "Please install Node.js from: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}
$nodeVersion = node --version
Write-Host "✅ Node.js is installed ($nodeVersion)" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Step 1: Initialize Git Repository" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Check if already a git repository
if (Test-Path ".git") {
    Write-Host "⚠️  Git repository already exists" -ForegroundColor Yellow
    $reinit = Read-Host "Do you want to reinitialize? (y/N)"
    if ($reinit -eq "y" -or $reinit -eq "Y") {
        Remove-Item -Recurse -Force .git
        git init
        Write-Host "✅ Git repository reinitialized" -ForegroundColor Green
    }
} else {
    git init
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Step 2: Stage Files" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

git add .
Write-Host "✅ All files staged" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Step 3: Create Initial Commit" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$commitMessage = Read-Host "Enter commit message (or press Enter for default)"
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = "Initial commit: FACEPrep Java Training Platform"
}

git commit -m "$commitMessage"
Write-Host "✅ Initial commit created" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Step 4: GitHub Repository Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "Please follow these steps:" -ForegroundColor Yellow
Write-Host "1. Go to https://github.com/new" -ForegroundColor White
Write-Host "2. Create a new repository (e.g., 'faceprep-java-slides')" -ForegroundColor White
Write-Host "3. DO NOT initialize with README, .gitignore, or license" -ForegroundColor White
Write-Host "4. Copy the repository URL" -ForegroundColor White
Write-Host ""

$repoUrl = Read-Host "Enter your GitHub repository URL (e.g., https://github.com/username/repo.git)"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "❌ No repository URL provided. Skipping remote setup." -ForegroundColor Red
} else {
    # Check if remote already exists
    $remoteExists = git remote get-url origin 2>$null
    if ($remoteExists) {
        Write-Host "⚠️  Remote 'origin' already exists" -ForegroundColor Yellow
        $updateRemote = Read-Host "Do you want to update it? (y/N)"
        if ($updateRemote -eq "y" -or $updateRemote -eq "Y") {
            git remote set-url origin $repoUrl
            Write-Host "✅ Remote 'origin' updated" -ForegroundColor Green
        }
    } else {
        git remote add origin $repoUrl
        Write-Host "✅ Remote 'origin' added" -ForegroundColor Green
    }

    Write-Host ""
    $pushNow = Read-Host "Do you want to push to GitHub now? (y/N)"
    if ($pushNow -eq "y" -or $pushNow -eq "Y") {
        git branch -M main
        git push -u origin main
        Write-Host "✅ Code pushed to GitHub" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Remember to push later with: git push -u origin main" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Step 5: Vercel Deployment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps for Vercel deployment:" -ForegroundColor Yellow
Write-Host "1. Go to https://vercel.com" -ForegroundColor White
Write-Host "2. Sign up / Log in with GitHub" -ForegroundColor White
Write-Host "3. Click 'Add New...' → 'Project'" -ForegroundColor White
Write-Host "4. Import your GitHub repository" -ForegroundColor White
Write-Host "5. Configure settings:" -ForegroundColor White
Write-Host "   - Build Command: npm run build:01" -ForegroundColor Gray
Write-Host "   - Output Directory: src/dist" -ForegroundColor Gray
Write-Host "6. Add Environment Variables:" -ForegroundColor White
Write-Host "   - VITE_EXECUTION_API_URL" -ForegroundColor Gray
Write-Host "   - VITE_EXECUTION_API_KEY" -ForegroundColor Gray
Write-Host "7. Click 'Deploy'" -ForegroundColor White
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✅ Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "📖 For detailed instructions, see DEPLOYMENT.md" -ForegroundColor Cyan
Write-Host ""

# Ask if user wants to open Vercel
$openVercel = Read-Host "Do you want to open Vercel in your browser? (y/N)"
if ($openVercel -eq "y" -or $openVercel -eq "Y") {
    Start-Process "https://vercel.com/new"
}

Write-Host ""
Write-Host "🎉 Happy Deploying!" -ForegroundColor Green
