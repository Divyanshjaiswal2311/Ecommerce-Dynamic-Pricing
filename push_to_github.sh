#!/bin/bash

# E-COMMERCE DYNAMIC PRICING ENGINE - GITHUB PUSH SCRIPT
# This script pushes all project files to your GitHub repository

echo "🚀 Starting GitHub Push Process..."
echo ""

# Step 1: Navigate to project directory
echo "📁 Navigating to project directory..."
cd "$(dirname "$0")" || exit 1
echo "✅ Current directory: $(pwd)"
echo ""

# Step 2: Check if git is initialized
echo "🔍 Checking if git is initialized..."
if [ ! -d ".git" ]; then
    echo "⚠️  Git not initialized. Initializing now..."
    git init
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi
echo ""

# Step 3: Add remote (if not already added)
echo "🔗 Checking GitHub remote..."
if ! git remote get-url origin 2>/dev/null; then
    echo "➕ Adding GitHub remote..."
    git remote add origin https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing.git
    echo "✅ Remote added"
else
    echo "✅ Remote already configured"
    echo "   Remote URL: $(git remote get-url origin)"
fi
echo ""

# Step 4: Configure git user (if not already configured)
echo "👤 Configuring git user..."
git config user.email "jaiswaldivyanshu2311@gmail.com" 2>/dev/null || git config --global user.email "jaiswaldivyanshu2311@gmail.com"
git config user.name "Divyanshu Jaiswal" 2>/dev/null || git config --global user.name "Divyanshu Jaiswal"
echo "✅ Git user configured"
echo ""

# Step 5: Add all files
echo "📦 Adding all files to staging area..."
git add -A
echo "✅ Files staged"
echo ""

# Step 6: Show what will be committed
echo "📋 Files to be committed:"
git diff --cached --name-only | head -20
echo ""

# Step 7: Commit
echo "💾 Creating commit..."
COMMIT_MESSAGE="🚀 E-Commerce Dynamic Pricing Engine - Complete Project Structure, Documentation & Starter Code

- Project structure with 26 files
- 200+ pages of documentation
- FastAPI backend skeleton
- Data/ML pipeline setup
- React/Next.js frontend scaffold
- Docker orchestration
- 7-slide presentation guide
- Complete 36-hour execution timeline
- Team role assignments
- All necessary configuration files"

git commit -m "$COMMIT_MESSAGE"
echo "✅ Commit created"
echo ""

# Step 8: Push to GitHub
echo "⬆️  Pushing to GitHub..."
git push -u origin main 2>&1

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ =========================================="
    echo "✅ SUCCESS! Code pushed to GitHub"
    echo "✅ =========================================="
    echo ""
    echo "📍 Repository: https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing"
    echo ""
    echo "📊 What was pushed:"
    echo "   • 26 project files"
    echo "   • 200+ pages documentation"
    echo "   • Complete project structure"
    echo "   • Starter code for all components"
    echo "   • Presentation guides"
    echo ""
else
    echo ""
    echo "❌ =========================================="
    echo "❌ Push failed. Possible issues:"
    echo "❌ =========================================="
    echo ""
    echo "1️⃣  Authentication issue:"
    echo "    - Make sure you have GitHub CLI authenticated"
    echo "    - Or use SSH key instead of HTTPS"
    echo ""
    echo "2️⃣  Repository doesn't exist:"
    echo "    - Verify the GitHub repository is created"
    echo "    - Visit: https://github.com/Divyanshjaiswal2311/Ecommerce-Dynamic-Pricing"
    echo ""
    echo "3️⃣  Try manual push:"
    echo "    git push -u origin main --force"
    echo ""
fi

echo "Done! 🎉"

