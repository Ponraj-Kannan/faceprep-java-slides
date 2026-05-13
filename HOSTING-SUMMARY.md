# 🌐 Hosting on Vercel - Complete Summary

## 📖 Table of Contents
1. [Prerequisites](#prerequisites)
2. [Quick Start](#quick-start)
3. [Detailed Steps](#detailed-steps)
4. [Configuration Files](#configuration-files)
5. [Environment Variables](#environment-variables)
6. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### What You Need:
- ✅ **GitHub Account** (free) - [Sign up here](https://github.com/signup)
- ✅ **Vercel Account** (free) - [Sign up here](https://vercel.com/signup)
- ✅ **Git Installed** - [Download here](https://git-scm.com/download/win)
- ✅ **Node.js >= 22.0** - [Download here](https://nodejs.org/)
- ✅ **Execution API Credentials** (URL & API Key)

### Check Your Setup:
```bash
git --version       # Should show git version
node --version      # Should show v22.x.x or higher
npm --version       # Should show npm version
```

---

## Quick Start

### 🎯 Fastest Way (3 Steps):

#### Step 1: Run Deployment Script
```powershell
.\deploy.ps1
```
Follow the prompts to set up Git and GitHub.

#### Step 2: Go to Vercel
Visit: https://vercel.com/new

#### Step 3: Import & Deploy
- Import your GitHub repository
- Add environment variables
- Click Deploy

**Done! Your site is live! 🎉**

---

## Detailed Steps

### 📝 Step-by-Step Guide

#### **STEP 1: Prepare Your Code**

Open PowerShell in your project directory:
```powershell
cd d:\faceprep-slidev-4-main\faceprep-slidev-4-main
```

#### **STEP 2: Initialize Git**

```bash
# Initialize Git repository
git init

# Check status
git status

# Stage all files
git add .

# Create first commit
git commit -m "Initial commit: FACEPrep Java Training Platform"
```

#### **STEP 3: Create GitHub Repository**

1. Go to: https://github.com/new
2. Repository name: `faceprep-java-slides` (or your choice)
3. Description: "Interactive Java training slides with live code execution"
4. **Important:** Keep it **Public** or **Private** (your choice)
5. **DO NOT** check any boxes (no README, no .gitignore, no license)
6. Click **"Create repository"**

#### **STEP 4: Connect to GitHub**

Copy the commands from GitHub (they look like this):

```bash
git remote add origin https://github.com/YOUR_USERNAME/faceprep-java-slides.git
git branch -M main
git push -u origin main
```

Replace `YOUR_USERNAME` with your actual GitHub username.

#### **STEP 5: Sign Up for Vercel**

1. Go to: https://vercel.com
2. Click **"Sign Up"**
3. Choose **"Continue with GitHub"** (easiest option)
4. Authorize Vercel to access your GitHub

#### **STEP 6: Import Project to Vercel**

1. On Vercel Dashboard, click **"Add New..."** → **"Project"**
2. You'll see a list of your GitHub repositories
3. Find **"faceprep-java-slides"** (or your repo name)
4. Click **"Import"**

#### **STEP 7: Configure Build Settings**

On the configuration page:

**Framework Preset:**
- Select: **"Other"** (or leave as detected)

**Root Directory:**
- Leave as: `./`

**Build and Output Settings:**
- **Build Command:** `npm run build:01`
- **Output Directory:** `src/dist`
- **Install Command:** `npm install` (default)

#### **STEP 8: Add Environment Variables**

Click **"Environment Variables"** section:

Add these two variables:

| Variable Name | Value | Environment |
|---------------|-------|-------------|
| `VITE_EXECUTION_API_URL` | `http://136.111.214.182:3000/run` | Production, Preview, Development |
| `VITE_EXECUTION_API_KEY` | `oc_44p2rak7p_...` (your key) | Production, Preview, Development |

**How to add:**
1. Type variable name in "Key" field
2. Type value in "Value" field
3. Make sure all three environments are selected
4. Click **"Add"**
5. Repeat for second variable

#### **STEP 9: Deploy!**

1. Click the big **"Deploy"** button
2. Wait 2-5 minutes for build to complete
3. Watch the build logs (optional but cool to see!)
4. When done, you'll see: **"Congratulations!"**

#### **STEP 10: Visit Your Site**

1. Click **"Visit"** button or copy the URL
2. Your site will be at: `https://your-project-name.vercel.app`
3. Test the code execution feature!

---

## Configuration Files

### Files Created for Deployment:

#### 1. `.gitignore`
Tells Git which files to ignore:
```
node_modules/
dist/
.env.local
.vercel
```

#### 2. `vercel.json`
Configures Vercel deployment:
```json
{
  "buildCommand": "npm run build:01",
  "outputDirectory": "src/dist",
  "framework": null,
  "rewrites": [
    { "source": "/api/(.*)", "destination": "/api/$1" },
    { "source": "/oc-api/(.*)", "destination": "/api/run" }
  ],
  "env": {
    "NODE_VERSION": "22"
  }
}
```

#### 3. `README.md`
Project documentation for GitHub

#### 4. `DEPLOYMENT.md`
Comprehensive deployment guide

---

## Environment Variables

### What They Do:

**`VITE_EXECUTION_API_URL`**
- The URL of your code execution API
- Example: `http://136.111.214.182:3000/run`
- Used by: `api/run.js` serverless function

**`VITE_EXECUTION_API_KEY`**
- Your OneCompiler API key
- Example: `oc_44p2rak7p_44p2rak88_873f73ecc8b6756b...`
- Used for: Authenticating API requests

### Where to Find Them:

Currently in your `.env.local` file:
```env
VITE_ONECOMPILER_API_KEY=oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c
```

### How They Work:

```
User Browser
    ↓
JavaRunner Component
    ↓
POST /oc-api/v1/run
    ↓
Vercel Serverless Function (api/run.js)
    ↓ (adds VITE_EXECUTION_API_KEY header)
Remote Execution API (VITE_EXECUTION_API_URL)
    ↓
Compiles & Runs Java Code
    ↓
Returns Output
    ↓
Displayed in Browser
```

---

## Troubleshooting

### ❌ Problem: Build Fails

**Error Message:**
```
Error: Command "npm run build:01" exited with 1
```

**Solutions:**
1. Check Node.js version:
   ```bash
   node --version  # Should be >= 22.0
   ```
2. Check if all dependencies are installed:
   ```bash
   npm install
   ```
3. Try building locally first:
   ```bash
   npm run build:01
   ```
4. Check Vercel build logs for specific errors

---

### ❌ Problem: Code Execution Doesn't Work

**Symptoms:**
- "Run Code" button does nothing
- Error: "API configuration missing"
- Timeout errors

**Solutions:**
1. **Verify Environment Variables:**
   - Go to Vercel Dashboard → Your Project → Settings → Environment Variables
   - Make sure both variables are set
   - Check for typos in variable names
   - Ensure they're enabled for "Production"

2. **Test API Endpoint:**
   ```bash
   curl -X POST https://your-project.vercel.app/api/run \
     -H "Content-Type: application/json" \
     -d '{"code":"System.out.println(\"test\");","language":"java"}'
   ```

3. **Check Serverless Function Logs:**
   - Vercel Dashboard → Your Project → Deployments
   - Click latest deployment → Functions
   - Look for errors in `/api/run` logs

---

### ❌ Problem: 404 Errors on Page Refresh

**Symptoms:**
- Direct URLs show 404
- Refreshing page breaks

**Solution:**
This is normal for single-page apps. Already configured in `vercel.json`.

---

### ❌ Problem: Git Push Fails

**Error:**
```
fatal: remote origin already exists
```

**Solution:**
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

---

### ❌ Problem: "Permission Denied" on deploy.ps1

**Error:**
```
cannot be loaded because running scripts is disabled
```

**Solution:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\deploy.ps1
```

---

## 🎯 Deployment Checklist

Use this checklist to ensure everything is set up:

### Pre-Deployment:
- [ ] Node.js >= 22.0 installed
- [ ] Git installed
- [ ] GitHub account created
- [ ] Vercel account created
- [ ] API credentials ready

### Git Setup:
- [ ] Git initialized (`git init`)
- [ ] Files staged (`git add .`)
- [ ] Initial commit created
- [ ] GitHub repository created
- [ ] Remote added
- [ ] Code pushed to GitHub

### Vercel Setup:
- [ ] Project imported to Vercel
- [ ] Build command set: `npm run build:01`
- [ ] Output directory set: `src/dist`
- [ ] `VITE_EXECUTION_API_URL` added
- [ ] `VITE_EXECUTION_API_KEY` added
- [ ] Environment variables enabled for all environments

### Post-Deployment:
- [ ] Build completed successfully
- [ ] Site loads without errors
- [ ] Slides display correctly
- [ ] Code editor appears
- [ ] "Run Code" button works
- [ ] Code execution returns output
- [ ] No console errors

---

## 🚀 Advanced: Deploy Multiple Sessions

### Option 1: Separate Projects (Recommended)

Create 3 separate Vercel projects:

**Project 1: Session 01**
- Build Command: `npm run build:01`
- URL: `session-01.vercel.app`

**Project 2: Session 02**
- Build Command: `npm run build:02`
- URL: `session-02.vercel.app`

**Project 3: Session 03**
- Build Command: `npm run build:03`
- URL: `session-03.vercel.app`

### Option 2: Single Project with Routes

Modify `package.json`:
```json
"scripts": {
  "build": "npm run build:01 && npm run build:02 && npm run build:03"
}
```

Then create a landing page to navigate between sessions.

---

## 📊 Monitoring Your Deployment

### Vercel Dashboard Features:

1. **Deployments Tab:**
   - See all deployments
   - View build logs
   - Rollback to previous versions

2. **Analytics Tab:**
   - Page views
   - Visitor statistics
   - Performance metrics

3. **Functions Tab:**
   - Serverless function logs
   - Execution time
   - Error rates

4. **Settings Tab:**
   - Environment variables
   - Custom domains
   - Build settings

---

## 🎉 Success Indicators

Your deployment is successful when:

✅ Build completes without errors
✅ Site loads at Vercel URL
✅ Slides render correctly
✅ Monaco editor appears
✅ Code can be typed
✅ "Run Code" executes Java code
✅ Output appears in console panel
✅ No errors in browser console

---

## 📞 Getting Help

### Resources:

- **Vercel Documentation:** https://vercel.com/docs
- **Slidev Documentation:** https://sli.dev
- **GitHub Documentation:** https://docs.github.com

### Common Issues:

- Check `DEPLOYMENT.md` for detailed troubleshooting
- Review Vercel build logs
- Test locally first: `npm run dev:01`
- Verify environment variables

---

## 🎓 What You've Learned

After completing this deployment, you now know how to:

✅ Initialize a Git repository
✅ Push code to GitHub
✅ Deploy to Vercel
✅ Configure environment variables
✅ Set up serverless functions
✅ Monitor deployments
✅ Troubleshoot common issues

---

## 🌟 Next Steps

1. **Custom Domain:** Add your own domain in Vercel settings
2. **CI/CD:** Every push to GitHub auto-deploys
3. **Preview Deployments:** Create branches for testing
4. **Analytics:** Monitor usage in Vercel dashboard
5. **Optimize:** Improve build times and performance

---

**Congratulations! Your FACEPrep Java Training Platform is now live! 🎉**

Share your deployment URL and start teaching!
