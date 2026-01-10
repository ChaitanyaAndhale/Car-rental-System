# Car Rental System - GitHub Upload Script
# Author: Chaitanya Andhale
# Date: January 10, 2026

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Car Rental System - GitHub Upload" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check Git Status
Write-Host "Step 1: Checking Git Status..." -ForegroundColor Yellow
git status
Write-Host ""

# Step 2: Add all new files
Write-Host "Step 2: Adding all files to Git..." -ForegroundColor Yellow
git add .gitignore
git add LICENSE
git add README.md
git add GITHUB_DEPLOYMENT_GUIDE.md
git add OWNERSHIP_UPDATE_SUMMARY.md
git add "Back_End/src/main/resources/properties.properties.template"
git add "Back_End/src/main/java/"
git add "Back_End/pom.xml"
git add "Front_End/"

Write-Host "Files added successfully!" -ForegroundColor Green
Write-Host ""

# Step 3: Show what will be committed
Write-Host "Step 3: Files ready to commit:" -ForegroundColor Yellow
git status --short
Write-Host ""

# Step 4: Commit
Write-Host "Step 4: Committing changes..." -ForegroundColor Yellow
$commitMessage = @"
feat: Complete Car Rental System by Chaitanya

- Updated all author information to Chaitanya
- Added comprehensive README with setup instructions
- Added MIT License
- Created GitHub deployment guide
- Protected sensitive credentials with template file
- Spring Boot backend with REST API
- HTML/CSS/Bootstrap responsive frontend
- User authentication and authorization
- Car, Driver, and Customer management
- Rental and return system
- MySQL database integration

Author: Chaitanya Andhale
"@

git commit -m $commitMessage
Write-Host "Committed successfully!" -ForegroundColor Green
Write-Host ""

# Step 5: Push to GitHub
Write-Host "Step 5: Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "Repository: https://github.com/ChaitanyaAndhale/Car-rental-System.git" -ForegroundColor Cyan
Write-Host ""

$response = Read-Host "Do you want to push to GitHub now? (Y/N)"
if ($response -eq 'Y' -or $response -eq 'y') {
    git push origin master
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  Successfully uploaded to GitHub!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "View your repository at:" -ForegroundColor Cyan
    Write-Host "https://github.com/ChaitanyaAndhale/Car-rental-System" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "Skipped push. You can push manually later with:" -ForegroundColor Yellow
    Write-Host "git push origin master" -ForegroundColor White
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Next Steps:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Visit your GitHub repository" -ForegroundColor White
Write-Host "2. Add repository description and topics" -ForegroundColor White
Write-Host "3. Add screenshots to README" -ForegroundColor White
Write-Host "4. Star your repository" -ForegroundColor White
Write-Host "5. Share with others!" -ForegroundColor White
Write-Host ""
