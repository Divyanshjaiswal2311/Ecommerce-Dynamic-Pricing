@echo off
REM Diagnostic Script to Debug GitHub Push Issues

echo ========================================
echo GIT DIAGNOSTIC REPORT
echo ========================================
echo.

cd "C:\Users\Prince Jaiswal\WebstormProjects\untitled"

echo 1. Git Version:
git --version
echo.

echo 2. Current Directory:
cd
echo.

echo 3. Remote Configuration:
git remote -v
echo.

echo 4. Current Branch:
git branch -a
echo.

echo 5. Latest Commit:
git log --oneline -1
echo.

echo 6. Git Status:
git status
echo.

echo 7. Staging Area:
git diff --cached --name-only | head -20
echo.

echo 8. Configuration:
git config --local --list
echo.

echo ========================================
echo IF YOU SEE ABOVE:
echo ========================================
echo.
echo ✅ Remote shows: origin https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing.git
echo    = Remote configured correctly
echo.
echo ✅ Branch shows: main or master
echo    = On correct branch
echo.
echo ✅ Latest commit shows: 🚀 E-Commerce Dynamic Pricing Engine...
echo    = Commit created successfully
echo.
echo ✅ Git status shows: nothing to commit
echo    = Ready to push
echo.
echo Then just run:
echo   git push origin main
echo.
echo If asked for password, use Personal Access Token from:
echo   https://github.com/settings/tokens
echo.
echo ========================================
pause

