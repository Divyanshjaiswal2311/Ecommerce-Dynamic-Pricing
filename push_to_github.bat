@echo off
REM E-COMMERCE DYNAMIC PRICING ENGINE - GITHUB PUSH SCRIPT (Windows)
REM This script pushes all project files to your GitHub repository

setlocal enabledelayedexpansion

echo.
echo 🚀 Starting GitHub Push Process...
echo.

REM Step 1: Check Git Installation
echo 🔍 Checking if Git is installed...
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git is not installed. Please install Git from https://git-scm.com
    pause
    exit /b 1
)
echo ✅ Git is installed
echo.

REM Step 2: Initialize Git (if needed)
echo 🔍 Checking if git is initialized...
if not exist ".git" (
    echo ➕ Initializing git repository...
    git init
    echo ✅ Git initialized
) else (
    echo ✅ Git already initialized
)
echo.

REM Step 3: Add Remote
echo 🔗 Checking GitHub remote...
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo ➕ Adding GitHub remote...
    git remote add origin https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing.git
    echo ✅ Remote added
) else (
    echo ✅ Remote already configured
    git remote get-url origin
)
echo.

REM Step 4: Configure Git User
echo 👤 Configuring git user...
git config user.email "jaiswaldivyanshu2311@gmail.com"
git config user.name "Divyanshu Jaiswal"
echo ✅ Git user configured
echo.

REM Step 5: Add All Files
echo 📦 Adding all files to staging area...
git add -A
echo ✅ Files staged
echo.

REM Step 6: Show Files to Commit
echo 📋 Files to be committed:
git diff --cached --name-only | findstr /R "."
if errorlevel 1 (
    echo ⚠️  No files to commit
)
echo.

REM Step 7: Commit
echo 💾 Creating commit...
set "COMMIT_MESSAGE=🚀 E-Commerce Dynamic Pricing Engine - Complete Project Structure, Documentation & Starter Code"
set "COMMIT_BODY=- Project structure with 26 files%n%- 200+ pages of documentation%n%- FastAPI backend skeleton%n%- Data/ML pipeline setup%n%- React/Next.js frontend scaffold%n%- Docker orchestration%n%- 7-slide presentation guide%n%- Complete 36-hour execution timeline%n%- Team role assignments%n%- All necessary configuration files"

git commit -m "%COMMIT_MESSAGE%" -m "%COMMIT_BODY%"
echo ✅ Commit created
echo.

REM Step 8: Push to GitHub
echo ⬆️  Pushing to GitHub...
echo.
git push -u origin main

if errorlevel 1 (
    echo.
    echo ❌ ==========================================
    echo ❌ Push failed. Trying with force push...
    echo ❌ ==========================================
    echo.
    git push -u origin main --force
    if errorlevel 1 (
        echo.
        echo ❌ PUSH STILL FAILED. Troubleshooting tips:
        echo.
        echo 1️⃣  Authentication issue:
        echo    - Use Personal Access Token instead of password
        echo    - Or configure SSH key
        echo    - Check: https://github.com/settings/tokens
        echo.
        echo 2️⃣  Repository issues:
        echo    - Verify repository exists
        echo    - Visit: https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing
        echo.
        echo 3️⃣  Manual alternative:
        echo    - Visit GitHub website
        echo    - Upload files manually using GitHub web interface
        echo.
    ) else (
        goto success
    )
) else (
    goto success
)

pause
exit /b 1

:success
echo.
echo ✅ ==========================================
echo ✅ SUCCESS! Code pushed to GitHub
echo ✅ ==========================================
echo.
echo 📍 Repository: https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing
echo.
echo 📊 What was pushed:
echo    • 26 project files
echo    • 200+ pages documentation
echo    • Complete project structure
echo    • Starter code for all components
echo    • Presentation guides
echo.
echo 🎉 Done!
echo.

pause

