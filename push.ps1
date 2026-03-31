$ErrorActionPreference = "Stop"

cd "C:\Users\Prince Jaiswal\WebstormProjects\untitled"

Write-Host "Checking git status..." -ForegroundColor Green
git status

Write-Host "`nPushing to GitHub..." -ForegroundColor Green
git push -u origin main -v

Write-Host "`nPush complete! Checking GitHub..." -ForegroundColor Green
git log --oneline -1

Write-Host "`nVisit: https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing" -ForegroundColor Cyan

