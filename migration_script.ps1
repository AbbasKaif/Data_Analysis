# migration_script.ps1
# Run this from: C:\Users\abbas\Downloads\New folder\Data_Analysis

Write-Host "Starting GitHub repository migration..." -ForegroundColor Green
Write-Host "Current directory: $pwd`n" -ForegroundColor Yellow

# Step 1: Initialize the main repository
Write-Host "Step 1: Initializing main repository..." -ForegroundColor Cyan
git init
git remote add origin https://github.com/AbbasKaif/Data_Analysis.git

# Step 2: Add the repositories as remotes with their respective folders
Write-Host "`nStep 2: Adding repositories as remotes..." -ForegroundColor Cyan

# Repository 1: AtliQ Mart
Write-Host "  - Adding AtliQ Mart repository..." -ForegroundColor Gray
git remote add atliq-mart https://github.com/AbbasKaif/Power-BI-AtliQ-Mart-Festive-Promotions.git

# Repository 2: Hospitality Revenue
Write-Host "  - Adding Hospitality Revenue repository..." -ForegroundColor Gray
git remote add hospitality https://github.com/AbbasKaif/Power-BI-Hospitality-Revenue.git

# Repository 3: Data Professionals Survey
Write-Host "  - Adding Data Professionals Survey repository..." -ForegroundColor Gray
git remote add survey https://github.com/AbbasKaif/PowerBI-Data-Professionals-Survey-Breakdown.git

# Step 3: Fetch all repositories
Write-Host "`nStep 3: Fetching all repositories..." -ForegroundColor Cyan
git fetch atliq-mart
git fetch hospitality
git fetch survey

# Step 4: Merge AtliQ Mart repository into PowerBI/AtliQ-Mart folder
Write-Host "`nStep 4: Merging AtliQ Mart repository..." -ForegroundColor Cyan
git merge --allow-unrelated-histories atliq-mart/main -m "Migrate AtliQ Mart repository"
if (Test-Path "Power-BI-AtliQ-Mart-Festive-Promotions") {
    Remove-Item -Recurse -Force "Power-BI-AtliQ-Mart-Festive-Promotions"
}
mkdir -Force "PowerBI/AtliQ-Mart"
git checkout atliq-mart/main -- .
git mv * PowerBI/AtliQ-Mart/ 2>$null
git mv .gitignore PowerBI/AtliQ-Mart/ 2>$null
git mv .github PowerBI/AtliQ-Mart/ 2>$null
git commit -m "Move AtliQ Mart files to PowerBI/AtliQ-Mart folder"

# Step 5: Merge Hospitality Revenue repository
Write-Host "`nStep 5: Merging Hospitality Revenue repository..." -ForegroundColor Cyan
git merge --allow-unrelated-histories hospitality/main -m "Migrate Hospitality Revenue repository"
if (Test-Path "Power-BI-Hospitality-Revenue") {
    Remove-Item -Recurse -Force "Power-BI-Hospitality-Revenue"
}
mkdir -Force "PowerBI/Hospitality-Revenue"
# Checkout only the files from hospitality branch
git checkout hospitality/main -- .
# Move all files except .git folder
Get-ChildItem -Exclude ".git", "PowerBI" | ForEach-Object {
    git mv $_ "PowerBI/Hospitality-Revenue/" 2>$null
}
git commit -m "Move Hospitality Revenue files to PowerBI/Hospitality-Revenue folder"

# Step 6: Merge Data Professionals Survey repository
Write-Host "`nStep 6: Merging Data Professionals Survey repository..." -ForegroundColor Cyan
git merge --allow-unrelated-histories survey/main -m "Migrate Data Professionals Survey repository"
if (Test-Path "PowerBI-Data-Professionals-Survey-Breakdown") {
    Remove-Item -Recurse -Force "PowerBI-Data-Professionals-Survey-Breakdown"
}
mkdir -Force "PowerBI/Data-Professionals-Survey"
# Checkout only the files from survey branch
git checkout survey/main -- .
# Move all files except .git folder and existing PowerBI folder
Get-ChildItem -Exclude ".git", "PowerBI" | ForEach-Object {
    git mv $_ "PowerBI/Data-Professionals-Survey/" 2>$null
}
git commit -m "Move Data Professionals Survey files to PowerBI/Data-Professionals-Survey folder"

# Step 7: Clean up remotes
Write-Host "`nStep 7: Cleaning up remotes..." -ForegroundColor Cyan
git remote remove atliq-mart
git remote remove hospitality
git remote remove survey

# Step 8: Push to GitHub
Write-Host "`nStep 8: Pushing to GitHub..." -ForegroundColor Cyan
Write-Host "Note: This will push all history and files to the Data_Analysis repository." -ForegroundColor Yellow
$push = Read-Host "Do you want to push now? (Y/N)"
if ($push -eq 'Y' -or $push -eq 'y') {
    git branch -M main
    git push -u origin main
    Write-Host "`nPush completed successfully!" -ForegroundColor Green
}

Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "MIGRATION COMPLETE!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host "`nYour repository now has the following structure:" -ForegroundColor Cyan
Write-Host "Data_Analysis/"
Write-Host "├── .git/"
Write-Host "└── PowerBI/"
Write-Host "    ├── AtliQ-Mart/"
Write-Host "    ├── Hospitality-Revenue/"
Write-Host "    └── Data-Professionals-Survey/"
Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "1. Verify the repository on GitHub.com"
Write-Host "2. Delete the 3 old repositories from your GitHub account"
Write-Host "3. Continue using only the Data_Analysis repository"
Write-Host "`nNote: The subfolders no longer have git tracking." -ForegroundColor Gray