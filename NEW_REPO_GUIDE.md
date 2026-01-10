# 🆕 Upload to NEW GitHub Repository - Quick Guide

## 📋 Prerequisites
- GitHub account
- Git installed on your computer
- Internet connection

---

## 🚀 Method 1: Automated Script (EASIEST)

### Run this command:
```powershell
cd c:\Users\91703\Car-Rental-System
.\upload-to-new-repo.ps1
```

The script will guide you through everything step-by-step!

---

## 📝 Method 2: Manual Upload (Step-by-Step)

### Step 1: Create New Repository on GitHub

1. **Go to:** https://github.com/new
2. **Repository name:** `Car-Rental-System` (or your preferred name)
3. **Description:** `Full-stack Car Rental Management System`
4. **Visibility:** Choose Public or Private
5. **⚠️ IMPORTANT:** 
   - ❌ DO NOT check "Add a README file"
   - ❌ DO NOT add .gitignore
   - ❌ DO NOT choose a license
   - (We already have these files!)
6. **Click:** "Create repository"

### Step 2: Copy Your Repository URL

After creating, you'll see a URL like:
```
https://github.com/YourUsername/Car-Rental-System.git
```
**Copy this URL!**

### Step 3: Open PowerShell/Terminal

```powershell
cd c:\Users\91703\Car-Rental-System
```

### Step 4: Remove Old Remote (if exists)

```bash
git remote remove origin
```

### Step 5: Add Your New Repository

Replace `YOUR_REPO_URL` with the URL you copied:

```bash
git remote add origin YOUR_REPO_URL
```

**Example:**
```bash
git remote add origin https://github.com/ChaitanyaAndhale/Car-Rental-System.git
```

### Step 6: Add All Files

```bash
git add .
```

### Step 7: Commit Changes

```bash
git commit -m "feat: Complete Car Rental System by Chaitanya"
```

### Step 8: Push to GitHub

```bash
git push -u origin master
```

**You'll be prompted for:**
- **Username:** Your GitHub username (e.g., ChaitanyaAndhale)
- **Password:** Your Personal Access Token (NOT your GitHub password!)

---

## 🔑 Getting Personal Access Token

### Why do I need this?
GitHub no longer accepts passwords for Git operations. You need a Personal Access Token (PAT).

### How to get it:

1. **Go to:** https://github.com/settings/tokens
2. **Click:** "Generate new token" → "Generate new token (classic)"
3. **Note:** "Car Rental System Access"
4. **Expiration:** Choose your preference (30 days, 60 days, or No expiration)
5. **Select scopes:** Check the `repo` box (this checks all repo-related boxes)
6. **Click:** "Generate token" at the bottom
7. **⚠️ IMPORTANT:** Copy the token immediately! You won't see it again!
8. **Save it** somewhere safe (like a password manager)

### Using the token:

When Git asks for password, paste your token (not your GitHub password).

---

## ✅ Verify Upload

After pushing, visit your repository:
```
https://github.com/YourUsername/Car-Rental-System
```

You should see all your files!

---

## 🎨 Enhance Your Repository

### Add Topics (Tags)

1. Click "⚙️ Settings" (gear icon) next to "About"
2. Add topics:
   - `java`
   - `spring-boot`
   - `mysql`
   - `car-rental`
   - `bootstrap`
   - `rest-api`
   - `hibernate`
   - `maven`
   - `full-stack`

### Update Description

Add this in the "About" section:
```
🚗 Full-stack Car Rental Management System with Spring Boot backend and Bootstrap frontend
```

### Add Website (Optional)

If you deploy it, add the live URL here.

---

## 📸 Add Screenshots (Optional but Recommended)

1. Create folder: `screenshots/`
2. Add images of your application
3. Update README.md with images:
   ```markdown
   ## Screenshots
   
   ![Home Page](screenshots/home.png)
   ![Dashboard](screenshots/dashboard.png)
   ```

---

## 🆘 Troubleshooting

### Error: "remote origin already exists"
```bash
git remote remove origin
git remote add origin YOUR_NEW_REPO_URL
```

### Error: "Authentication failed"
- Make sure you're using Personal Access Token, not password
- Check if token has `repo` scope
- Generate a new token if needed

### Error: "Repository not found"
- Check if repository URL is correct
- Make sure repository exists on GitHub
- Check if you have access to the repository

### Error: "Permission denied"
- Verify you're logged in with correct GitHub account
- Check repository permissions
- Regenerate Personal Access Token with correct scopes

---

## 📊 What Gets Uploaded

### ✅ Included:
- All Java source code (with your name as author)
- Frontend files (HTML, CSS, JavaScript)
- Documentation (README, guides)
- Configuration templates
- License file
- .gitignore

### ❌ NOT Included (Protected):
- `properties.properties` (your actual database password)
- `target/` folder (build artifacts)
- `.class` files
- IDE configuration files
- Temporary files

---

## 🎯 Quick Command Summary

```bash
# Navigate to project
cd c:\Users\91703\Car-Rental-System

# Remove old remote
git remote remove origin

# Add new remote (replace with your URL)
git remote add origin https://github.com/YourUsername/Car-Rental-System.git

# Add files
git add .

# Commit
git commit -m "feat: Complete Car Rental System by Chaitanya"

# Push
git push -u origin master
```

---

## ✨ After Upload Checklist

- [ ] Repository is visible on GitHub
- [ ] All files are present
- [ ] README displays correctly
- [ ] Description and topics added
- [ ] Repository starred ⭐
- [ ] Shared with friends/colleagues (optional)

---

## 🎉 Success!

Your Car Rental System is now on GitHub!

**Next Steps:**
1. Keep your code updated with regular commits
2. Add screenshots and improve documentation
3. Consider adding CI/CD pipelines
4. Share your repository!

---

**Author:** Chaitanya Andhale  
**Date:** January 10, 2026  
**License:** MIT
