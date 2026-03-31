@echo off
REM Manual Push Instructions for GitHub

echo ========================================
echo GITHUB PUSH - Manual Instructions
echo ========================================
echo.
echo Your repository: https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing
echo.
echo OPTION 1: Using Personal Access Token (Recommended)
echo =================================================
echo 1. Go to: https://github.com/settings/tokens
echo 2. Click "Generate new token (classic)"
echo 3. Select "repo" scope
echo 4. Copy the token
echo 5. Run this command:
echo.
echo git push -u origin main
echo.
echo When prompted for password, paste your token (not your GitHub password)
echo.
echo OPTION 2: Using SSH
echo ==================
echo 1. Generate SSH key: ssh-keygen -t ed25519
echo 2. Add to GitHub: https://github.com/settings/ssh/new
echo 3. Update remote: git remote set-url origin git@github.com:Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing.git
echo 4. Push: git push -u origin main
echo.
echo OPTION 3: Check Current Status
echo ==============================
echo Run these commands to debug:
echo.
echo git remote -v
echo git log --oneline -1
echo git branch -a
echo git status
echo.
echo ========================================
pause

