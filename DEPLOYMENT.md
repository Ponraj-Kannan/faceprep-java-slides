# 🚀 Vercel Deployment Guide

## Step 1: Prepare Your Project

### 1.1 Initialize Git Repository

```bash
# Navigate to your project directory
cd d:\faceprep-slidev-4-main\faceprep-slidev-4-main

# Initialize Git
git init

# Add all files
git add .

# Create first commit
git commit -m "Initial commit: FACEPrep Java Training Platform"
```

### 1.2 Create GitHub Repository

1. Go to [GitHub](https://github.com)
2. Click the **"+"** icon → **"New repository"**
3. Name it: `faceprep-java-slides` (or any name you prefer)
4. **DO NOT** initialize with README (we already have one)
5. Click **"Create repository"**

### 1.3 Push to GitHub

```bash
# Add remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/faceprep-java-slides.git

# Push to GitHub
git branch -M main
git push -u origin main
```

---

## Step 2: Deploy to Vercel

### 2.1 Sign Up / Log In to Vercel

1. Go to [Vercel](https://vercel.com)
2. Click **"Sign Up"** or **"Log In"**
3. Choose **"Continue with GitHub"** (recommended)
4. Authorize Vercel to access your GitHub account

### 2.2 Import Your Project

1. On Vercel Dashboard, click **"Add New..."** → **"Project"**
2. Find your repository: `faceprep-java-slides`
3. Click **"Import"**

### 2.3 Configure Project Settings

**Framework Preset:** Other (or leave as detected)

**Build & Output Settings:**
- **Build Command:** `npm run build:01` (or leave default)
- **Output Directory:** `src/dist`
- **Install Command:** `npm install`

**Root Directory:** `./` (leave as is)

### 2.4 Add Environment Variables

Click **"Environment Variables"** and add:

| Name | Value |
|------|-------|
| `VITE_EXECUTION_API_URL` | Your execution API URL (e.g., `http://136.111.214.182:3000/run`) |
| `VITE_EXECUTION_API_KEY` | Your OneCompiler API key |

**Important:** 
- Click **"Add"** after each variable
- Make sure to select **"Production"**, **"Preview"**, and **"Development"** for each

### 2.5 Deploy

1. Click **"Deploy"**
2. Wait for the build to complete (2-5 minutes)
3. Once done, you'll see: **"Congratulations! Your project has been deployed."**
4. Click **"Visit"** to see your live site

---

## Step 3: Post-Deployment Configuration

### 3.1 Custom Domain (Optional)

1. Go to your project in Vercel
2. Click **"Settings"** → **"Domains"**
3. Add your custom domain
4. Follow DNS configuration instructions

### 3.2 Deploy Multiple Sessions

To deploy different sessions, you can:

**Option A: Create Multiple Projects**
- Deploy Session 01 as one project
- Deploy Session 02 as another project
- Each with different build commands

**Option B: Use Environment Variables**
```bash
# In vercel.json, you can specify which session to build
# Or create multiple vercel.json files
```

**Option C: Deploy All Sessions**
Create a custom build script that builds all sessions:

```json
// In package.json
"scripts": {
  "build:all": "npm run build:01 && npm run build:02 && npm run build:03"
}
```

Then update `vercel.json`:
```json
{
  "buildCommand": "npm run build:all"
}
```

---

## Step 4: Verify Deployment

### 4.1 Test Your Site

1. Visit your Vercel URL (e.g., `https://your-project.vercel.app`)
2. Check if slides load correctly
3. Test the JavaRunner component:
   - Write some Java code
   - Click "Run Code"
   - Verify output appears

### 4.2 Check Serverless Function

The API endpoint should work at:
```
https://your-project.vercel.app/api/run
```

### 4.3 Monitor Logs

1. Go to Vercel Dashboard
2. Click your project
3. Go to **"Deployments"** → Click latest deployment
4. Click **"Functions"** to see serverless function logs

---

## Step 5: Continuous Deployment

Now, every time you push to GitHub:

```bash
# Make changes to your code
git add .
git commit -m "Update slides"
git push
```

Vercel will **automatically**:
1. Detect the push
2. Build your project
3. Deploy the new version
4. Provide a preview URL

---

## 🔧 Troubleshooting

### Build Fails

**Error:** `Command "npm run build:01" exited with 1`

**Solution:**
1. Check if all dependencies are in `package.json`
2. Verify Node.js version (should be >= 22.0)
3. Check build logs in Vercel dashboard

### API Not Working

**Error:** Code execution fails

**Solution:**
1. Verify environment variables are set correctly
2. Check if `VITE_EXECUTION_API_URL` is accessible
3. Verify API key is valid
4. Check serverless function logs

### 404 on Routes

**Error:** Refreshing page shows 404

**Solution:**
Add to `vercel.json`:
```json
{
  "routes": [
    { "handle": "filesystem" },
    { "src": "/(.*)", "dest": "/index.html" }
  ]
}
```

---

## 📊 Deployment Checklist

- [ ] Git repository initialized
- [ ] Code pushed to GitHub
- [ ] Vercel account created
- [ ] Project imported to Vercel
- [ ] Environment variables added
- [ ] Build command configured
- [ ] Output directory set to `src/dist`
- [ ] First deployment successful
- [ ] Site loads correctly
- [ ] Code execution works
- [ ] Custom domain configured (optional)

---

## 🎉 Success!

Your FACEPrep Java Training Platform is now live on Vercel!

**Share your deployment URL:**
```
https://your-project.vercel.app
```

---

## 📚 Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Slidev Documentation](https://sli.dev)
- [GitHub Documentation](https://docs.github.com)

---

## 🆘 Need Help?

If you encounter issues:
1. Check Vercel deployment logs
2. Review build output
3. Verify environment variables
4. Test locally first: `npm run dev:01`
