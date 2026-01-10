# 🚀 GitHub Deployment Guide - Car Rental System

This guide will help you upload and maintain your Car Rental System on GitHub with full functionality.

## 📋 Table of Contents
1. [Pre-Upload Checklist](#pre-upload-checklist)
2. [Initial Upload to GitHub](#initial-upload-to-github)
3. [Protecting Sensitive Information](#protecting-sensitive-information)
4. [Updating Your Repository](#updating-your-repository)
5. [Best Practices](#best-practices)
6. [Troubleshooting](#troubleshooting)

---

## ✅ Pre-Upload Checklist

Before uploading to GitHub, ensure:

- [ ] All code is tested and working
- [ ] Sensitive credentials are removed or templated
- [ ] `.gitignore` file is properly configured
- [ ] README.md is complete and informative
- [ ] License file is added
- [ ] Build artifacts are excluded (target/, .class files)

---

## 📤 Initial Upload to GitHub

### Step 1: Clean Build Artifacts

```bash
cd Back_End
mvn clean
cd ..
```

### Step 2: Check Git Status

```bash
git status
```

### Step 3: Add All Files

```bash
# Add all files except those in .gitignore
git add .

# Or add specific files
git add README.md
git add LICENSE
git add .gitignore
git add Back_End/
git add Front_End/
```

### Step 4: Commit Changes

```bash
git commit -m "Initial commit: Car Rental System by Chaitanya"
```

Or use a more detailed commit message:

```bash
git commit -m "feat: Complete Car Rental System

- Spring Boot backend with REST API
- HTML/CSS/Bootstrap frontend
- User authentication and authorization
- Car management and rental system
- Driver and customer management
- Database integration with MySQL

Author: Chaitanya Andhale"
```

### Step 5: Push to GitHub

```bash
# If you haven't set up the remote yet
git remote add origin https://github.com/ChaitanyaAndhale/Car-rental-System.git

# Push to GitHub
git push -u origin master
```

If you encounter authentication issues, you may need to use a Personal Access Token (PAT):

1. Go to GitHub → Settings → Developer settings → Personal access tokens
2. Generate a new token with `repo` permissions
3. Use the token as your password when pushing

---

## 🔒 Protecting Sensitive Information

### Important: Never Commit Passwords!

Your `properties.properties` file contains sensitive database credentials. Here's how to handle it:

### Option 1: Use Template File (Recommended)

1. **Create a template file** (already done):
   - `properties.properties.template` - This goes to GitHub
   - `properties.properties` - This stays local (in .gitignore)

2. **Update .gitignore** to exclude the real properties file:

```bash
# Add this line to .gitignore if not already present
Back_End/src/main/resources/properties.properties
```

3. **Keep the template in version control**:

```bash
git add Back_End/src/main/resources/properties.properties.template
git commit -m "Add properties template file"
```

### Option 2: Use Environment Variables (Production)

Modify your code to read from environment variables:

```java
String dbPassword = System.getenv("DB_PASSWORD");
```

### Current Status Check

```bash
# Check if properties.properties is being tracked
git ls-files | grep properties.properties

# If it shows up, remove it from tracking
git rm --cached Back_End/src/main/resources/properties.properties
git commit -m "Remove sensitive properties file from tracking"
```

---

## 🔄 Updating Your Repository

### Regular Updates

```bash
# 1. Check what changed
git status

# 2. Add changes
git add .

# 3. Commit with meaningful message
git commit -m "feat: Add new feature description"

# 4. Push to GitHub
git push origin master
```

### Commit Message Best Practices

Use conventional commits:

```bash
# New feature
git commit -m "feat: Add driver management feature"

# Bug fix
git commit -m "fix: Resolve login authentication issue"

# Documentation
git commit -m "docs: Update README with deployment instructions"

# Refactoring
git commit -m "refactor: Improve car service layer code"

# Style changes
git commit -m "style: Format code and fix indentation"

# Performance
git commit -m "perf: Optimize database queries"
```

---

## 🎯 Best Practices

### 1. Branch Strategy

Create branches for new features:

```bash
# Create and switch to new branch
git checkout -b feature/new-payment-system

# Work on your feature...

# Commit changes
git add .
git commit -m "feat: Add payment integration"

# Push branch to GitHub
git push origin feature/new-payment-system

# Merge back to master (after testing)
git checkout master
git merge feature/new-payment-system
git push origin master
```

### 2. Regular Commits

- Commit frequently with small, logical changes
- Write clear, descriptive commit messages
- Don't commit broken code to master

### 3. Keep README Updated

Update README.md whenever you:
- Add new features
- Change configuration
- Update dependencies
- Modify setup instructions

### 4. Use .gitignore Effectively

Your `.gitignore` already excludes:
- Build artifacts (`target/`, `*.class`)
- IDE files (`.idea/`, `.vscode/`)
- OS files (`Thumbs.db`, `.DS_Store`)
- Sensitive files (can add `*.properties`)

### 5. Tag Releases

```bash
# Create a version tag
git tag -a v1.0.0 -m "Version 1.0.0 - Initial Release"

# Push tags to GitHub
git push origin --tags
```

---

## 🛠️ Troubleshooting

### Issue: Large Files Error

```bash
# If you accidentally committed large files
git filter-branch --tree-filter 'rm -rf path/to/large/file' HEAD
```

### Issue: Merge Conflicts

```bash
# Pull latest changes
git pull origin master

# Resolve conflicts in your editor
# Then:
git add .
git commit -m "Resolve merge conflicts"
git push origin master
```

### Issue: Undo Last Commit

```bash
# Undo commit but keep changes
git reset --soft HEAD~1

# Undo commit and discard changes
git reset --hard HEAD~1
```

### Issue: Already Pushed Sensitive Data

If you accidentally pushed passwords:

1. **Immediately change the password** in your database
2. **Remove from Git history**:
   ```bash
   git filter-branch --force --index-filter \
   "git rm --cached --ignore-unmatch Back_End/src/main/resources/properties.properties" \
   --prune-empty --tag-name-filter cat -- --all
   
   git push origin --force --all
   ```
3. **Add to .gitignore** to prevent future commits

---

## 📊 GitHub Repository Settings

### Enable These Features:

1. **Issues** - For bug tracking
2. **Wiki** - For detailed documentation
3. **Projects** - For project management
4. **Actions** - For CI/CD (optional)

### Add Repository Topics:

- `java`
- `spring-boot`
- `mysql`
- `car-rental`
- `bootstrap`
- `rest-api`
- `hibernate`
- `maven`

### Create Repository Description:

```
🚗 Full-stack Car Rental Management System with Spring Boot backend and Bootstrap frontend
```

---

## 🎨 Enhance Your Repository

### Add Badges to README

```markdown
![Java](https://img.shields.io/badge/Java-8+-orange)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-5.3-green)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue)
![License](https://img.shields.io/badge/License-MIT-yellow)
```

### Add Screenshots

1. Create a `screenshots` folder
2. Add application screenshots
3. Reference in README.md

---

## 📝 Quick Command Reference

```bash
# Check status
git status

# Add all changes
git add .

# Commit changes
git commit -m "Your message"

# Push to GitHub
git push origin master

# Pull latest changes
git pull origin master

# View commit history
git log --oneline

# Create new branch
git checkout -b branch-name

# Switch branches
git checkout branch-name

# Delete branch
git branch -d branch-name
```

---

## ✅ Final Checklist Before Push

- [ ] Code compiles without errors
- [ ] All tests pass (if any)
- [ ] No sensitive data in commits
- [ ] .gitignore is properly configured
- [ ] README.md is updated
- [ ] Commit messages are clear
- [ ] Build artifacts are cleaned

---

## 🎉 Success!

Your Car Rental System is now on GitHub! 

**Repository URL:** https://github.com/ChaitanyaAndhale/Car-rental-System

### Next Steps:

1. ⭐ Star your own repository
2. 📝 Add detailed description
3. 🏷️ Add repository topics
4. 📸 Add screenshots
5. 🔗 Share with others!

---

**Author:** Chaitanya Andhale  
**Date:** January 10, 2026  
**Version:** 1.0
