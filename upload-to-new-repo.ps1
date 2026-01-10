# 🚀 Upload to NEW GitHub Repository
# Author: Chaitanya Andhale
# This script will help you upload to a brand new repository

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Upload to NEW GitHub Repository" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "STEP 1: Create New Repository on GitHub" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Go to: https://github.com/new" -ForegroundColor White
Write-Host "2. Repository name: Car-Rental-System" -ForegroundColor White
Write-Host "   (or any name you prefer)" -ForegroundColor Gray
Write-Host "3. Description: Full-stack Car Rental Management System" -ForegroundColor White
Write-Host "4. Choose: Public or Private" -ForegroundColor White
Write-Host "5. DO NOT initialize with README, .gitignore, or license" -ForegroundColor Red
Write-Host "   (we already have these files)" -ForegroundColor Gray
Write-Host "6. Click 'Create repository'" -ForegroundColor White
Write-Host ""

$continue = Read-Host "Have you created the repository on GitHub? (Y/N)"
if ($continue -ne 'Y' -and $continue -ne 'y') {
    Write-Host "Please create the repository first, then run this script again." -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "STEP 2: Enter Your New Repository URL" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "Example: https://github.com/ChaitanyaAndhale/Car-Rental-System.git" -ForegroundColor Gray
Write-Host ""
$repoUrl = Read-Host "Enter your new repository URL"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "Error: Repository URL cannot be empty!" -ForegroundColor Red
    exit
}

Write-Host ""
Write-Host "STEP 3: Removing Old Remote (if exists)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
git remote remove origin 2>$null
Write-Host "Old remote removed (if it existed)" -ForegroundColor Green
Write-Host ""

Write-Host "STEP 4: Adding New Remote" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
git remote add origin $repoUrl
Write-Host "New remote added: $repoUrl" -ForegroundColor Green
Write-Host ""

Write-Host "STEP 5: Preparing Files" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Write-Host "Adding all files to Git..." -ForegroundColor White

# Add all files
git add .gitignore
git add LICENSE
git add README.md
git add GITHUB_DEPLOYMENT_GUIDE.md
git add OWNERSHIP_UPDATE_SUMMARY.md
git add QUICK_START.md
git add "Back_End/src/main/resources/properties.properties.template"
git add "Back_End/src/main/java/"
git add "Back_End/pom.xml"
git add "Front_End/"
git add "*.md"
git add "*.ps1"

Write-Host "Files added successfully!" -ForegroundColor Green
Write-Host ""

Write-Host "STEP 6: Checking Status" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
git status --short
Write-Host ""

Write-Host "STEP 7: Creating Commit" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow

$commitMessage = @"
feat: Complete Car Rental System by Chaitanya

🚗 Full-stack Car Rental Management System

Features:
- Spring Boot REST API backend
- HTML/CSS/Bootstrap responsive frontend
- User authentication & authorization (Admin, Customer, Driver)
- Car inventory management
- Rental and return system
- Driver management
- Customer registration with document upload
- MySQL database integration
- Comprehensive documentation

Technologies:
- Java 8+ with Spring Framework
- Spring Boot, Spring Data JPA, Hibernate
- MySQL 8.0
- Bootstrap 5, jQuery
- Maven build system

Author: Chaitanya Andhale
License: MIT
"@

git commit -m $commitMessage
Write-Host "Commit created successfully!" -ForegroundColor Green
Write-Host ""

Write-Host "STEP 8: Pushing to GitHub" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Write-Host ""
Write-Host "⚠️  IMPORTANT: Authentication Required" -ForegroundColor Red
Write-Host ""
Write-Host "You will be prompted for credentials:" -ForegroundColor White
Write-Host "  Username: ChaitanyaAndhale" -ForegroundColor Cyan
Write-Host "  Password: Use your Personal Access Token (NOT your GitHub password)" -ForegroundColor Cyan
Write-Host ""
Write-Host "Don't have a token? Get one here:" -ForegroundColor Yellow
Write-Host "  https://github.com/settings/tokens" -ForegroundColor Cyan
Write-Host "  (Select 'repo' scope when creating)" -ForegroundColor Gray
Write-Host ""

$push = Read-Host "Ready to push to GitHub? (Y/N)"
if ($push -eq 'Y' -or $push -eq 'y') {
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor White
    git push -u origin master
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  ✅ SUCCESS! Repository Uploaded!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Your repository is now live at:" -ForegroundColor Cyan
        Write-Host $repoUrl.Replace('.git', '') -ForegroundColor White
        Write-Host ""
        Write-Host "Next Steps:" -ForegroundColor Yellow
        Write-Host "1. Visit your repository" -ForegroundColor White
        Write-Host "2. Add repository topics (java, spring-boot, mysql, etc.)" -ForegroundColor White
        Write-Host "3. Add screenshots to README" -ForegroundColor White
        Write-Host "4. Star your repository ⭐" -ForegroundColor White
        Write-Host "5. Share with others!" -ForegroundColor White
    }
    else {
        Write-Host ""
        Write-Host "❌ Push failed. Common issues:" -ForegroundColor Red
        Write-Host "1. Wrong credentials (use Personal Access Token, not password)" -ForegroundColor Yellow
        Write-Host "2. Repository doesn't exist on GitHub" -ForegroundColor Yellow
        Write-Host "3. No internet connection" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Try again with: git push -u origin master" -ForegroundColor Cyan
    }
}
else {
    Write-Host ""
    Write-Host "Push cancelled. You can push manually later with:" -ForegroundColor Yellow
    Write-Host "git push -u origin master" -ForegroundColor White
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Script completed!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
