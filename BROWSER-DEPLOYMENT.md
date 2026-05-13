# 🌐 Deploy Using Browser Only (No Command Line!)

## Perfect for uploading via GitHub.com and deploying via Vercel.com

---

## 📋 What You Need

- ✅ GitHub account (you have this!)
- ✅ Vercel account (you have this!)
- ✅ Chrome browser
- ✅ Your project folder on your computer

---

## 🚀 Step-by-Step Guide

### **PART 1: Upload to GitHub (Using Browser)**

#### Step 1: Prepare Your Project Folder

1. Open File Explorer
2. Navigate to: `d:\faceprep-slidev-4-main\faceprep-slidev-4-main`
3. **Important:** You need to create a ZIP file of your project

**How to create ZIP:**
- Right-click on the `faceprep-slidev-4-main` folder
- Select **"Send to"** → **"Compressed (zipped) folder"**
- Name it: `faceprep-java-slides.zip`

---

#### Step 2: Create New Repository on GitHub

1. Open Chrome and go to: **https://github.com**
2. Log in to your account
3. Click the **"+"** icon (top right) → **"New repository"**

**Fill in the details:**
- **Repository name:** `faceprep-java-slides`
- **Description:** "Interactive Java training slides with live code execution"
- **Visibility:** Choose **Public** or **Private** (your choice)
- **Important:** ✅ Check **"Add a README file"** (this makes uploading easier)
- **Important:** ✅ Add .gitignore → Select **"Node"** from dropdown
- Click **"Create repository"**

---

#### Step 3: Upload Your Files to GitHub

Now you have an empty repository. Let's upload your files:

1. You should see your new repository page
2. Click **"Add file"** button → **"Upload files"**

**Option A: Upload ZIP (Easier)**
3. Drag and drop your `faceprep-java-slides.zip` file
4. Wait for upload to complete
5. Scroll down to "Commit changes"
6. Write commit message: "Initial commit: FACEPrep Java Training Platform"
7. Click **"Commit changes"**

**Option B: Upload Folder Contents (Better)**
3. Open your project folder: `d:\faceprep-slidev-4-main\faceprep-slidev-4-main`
4. Select ALL files and folders (Ctrl+A)
5. Drag and drop them into the GitHub upload area
6. Wait for all files to upload (may take 2-5 minutes)
7. Scroll down to "Commit changes"
8. Write commit message: "Initial commit: FACEPrep Java Training Platform"
9. Click **"Commit changes"**

**⚠️ Note:** GitHub has a 100MB file size limit. If you get errors:
- Don't upload the `node_modules` folder (it will be installed by Vercel)
- The `.gitignore` file should already exclude it

---

#### Step 4: Verify Upload

1. You should now see all your files in the repository
2. Check that you can see:
   - ✅ `api/` folder
   - ✅ `src/` folder
   - ✅ `package.json`
   - ✅ `vercel.json`
   - ✅ All the `.md` files

**Perfect! Your code is now on GitHub! 🎉**

---

### **PART 2: Deploy to Vercel (Using Browser)**

#### Step 1: Go to Vercel

1. Open a new tab in Chrome
2. Go to: **https://vercel.com**
3. Click **"Log In"** (top right)
4. Log in with your Vercel account

---

#### Step 2: Import Your Project

1. On Vercel Dashboard, click **"Add New..."** button
2. Select **"Project"** from dropdown
3. You'll see "Import Git Repository" page

**If you logged in with GitHub:**
- You should see your repositories listed
- Find **"faceprep-java-slides"**
- Click **"Import"** button next to it

**If you don't see your repository:**
- Click **"Adjust GitHub App Permissions"**
- Grant Vercel access to your repositories
- Come back and refresh the page
- Now you should see your repository

---

#### Step 3: Configure Project Settings

You'll see the "Configure Project" page:

**1. Project Name:**
- Leave as default or change to: `faceprep-java-slides`

**2. Framework Preset:**
- Select: **"Other"** (from dropdown)

**3. Root Directory:**
- Leave as: `./` (default)

**4. Build and Output Settings:**

Click **"Override"** to customize:

| Setting | Value |
|---------|-------|
| **Build Command** | `npm run build:01` |
| **Output Directory** | `src/dist` |
| **Install Command** | `npm install` |

**How to fill:**
- Click the **"Override"** toggle for "Build Command"
- Clear the field and type: `npm run build:01`
- Click the **"Override"** toggle for "Output Directory"
- Clear the field and type: `src/dist`

---

#### Step 4: Add Environment Variables

This is **VERY IMPORTANT** for code execution to work!

Scroll down to **"Environment Variables"** section:

**Variable 1:**
1. In the "Key" field, type: `VITE_EXECUTION_API_URL`
2. In the "Value" field, type: `http://136.111.214.182:3000/run`
3. Make sure all three checkboxes are checked:
   - ✅ Production
   - ✅ Preview
   - ✅ Development
4. Click **"Add"** button

**Variable 2:**
1. In the "Key" field, type: `VITE_EXECUTION_API_KEY`
2. In the "Value" field, type: `oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c`
3. Make sure all three checkboxes are checked:
   - ✅ Production
   - ✅ Preview
   - ✅ Development
4. Click **"Add"** button

**You should now see both variables listed below.**

---

#### Step 5: Deploy!

1. Scroll to the bottom
2. Click the big blue **"Deploy"** button
3. Wait for deployment (2-5 minutes)

**What you'll see:**
- Building... (installing dependencies)
- Running Build Command...
- Uploading...
- Assigning Domain...

**Watch the logs** - it's interesting to see what's happening!

---

#### Step 6: Success! 🎉

When deployment is complete, you'll see:

**"Congratulations! Your project has been successfully deployed."**

You'll see three buttons:
- **Visit** - Opens your live site
- **Dashboard** - Go to project dashboard
- **Continue to Dashboard** - Same as above

---

#### Step 7: Test Your Site

1. Click **"Visit"** button
2. Your site will open at: `https://your-project-name.vercel.app`
3. You should see your Java training slides!

**Test the code execution:**
1. Navigate through the slides
2. Find a slide with the code editor (JavaRunner)
3. Write some Java code:
   ```java
   public class Main {
       public static void main(String[] args) {
           System.out.println("Hello from Vercel!");
       }
   }
   ```
4. Click **"Run Code"** button
5. You should see output: `Hello from Vercel!`

**If code execution works, you're all set! 🎉**

---

## 🔄 How to Update Your Site Later

### Method 1: Upload New Files via GitHub

1. Go to your GitHub repository
2. Navigate to the file you want to change
3. Click the **pencil icon** (Edit this file)
4. Make your changes
5. Scroll down and click **"Commit changes"**
6. Vercel will **automatically** detect the change and redeploy!

### Method 2: Upload New Files

1. Go to your GitHub repository
2. Click **"Add file"** → **"Upload files"**
3. Upload your updated files
4. Commit changes
5. Vercel auto-deploys!

---

## 📊 Your Deployment URLs

After deployment, you'll have:

**Production URL:**
```
https://your-project-name.vercel.app
```

**Project Dashboard:**
```
https://vercel.com/your-username/your-project-name
```

---

## ✅ Verification Checklist

Make sure everything works:

- [ ] Site loads at Vercel URL
- [ ] Slides display correctly
- [ ] Images load
- [ ] Code editor appears (Monaco Editor)
- [ ] Can type code in editor
- [ ] "Run Code" button is visible
- [ ] Clicking "Run Code" executes the code
- [ ] Output appears in console panel
- [ ] No errors in browser console (Press F12 to check)

---

## 🆘 Troubleshooting

### Problem: Build Failed

**Error:** "Build failed with exit code 1"

**Solutions:**
1. Check if you uploaded `package.json` file
2. Make sure `vercel.json` is uploaded
3. Check build logs in Vercel dashboard
4. Verify build command is: `npm run build:01`
5. Verify output directory is: `src/dist`

**How to check logs:**
- Go to Vercel Dashboard
- Click your project
- Click "Deployments" tab
- Click the failed deployment
- Read the error messages

---

### Problem: Code Execution Doesn't Work

**Symptoms:**
- "Run Code" button does nothing
- Error: "API configuration missing"
- Timeout errors

**Solutions:**

1. **Check Environment Variables:**
   - Go to Vercel Dashboard
   - Click your project
   - Click "Settings" tab
   - Click "Environment Variables"
   - Verify both variables are there:
     - `VITE_EXECUTION_API_URL`
     - `VITE_EXECUTION_API_KEY`
   - If missing, add them and redeploy

2. **Redeploy:**
   - Go to "Deployments" tab
   - Click the three dots (...) on latest deployment
   - Click "Redeploy"

---

### Problem: Files Too Large to Upload

**Error:** "File is too large" or upload fails

**Solution:**

**Don't upload these folders:**
- ❌ `node_modules/` (Vercel will install dependencies)
- ❌ `dist/` or `src/dist/` (Vercel will build this)
- ❌ `.git/` (not needed)

**Only upload:**
- ✅ `api/` folder
- ✅ `src/` folder (without dist subfolder)
- ✅ `assets/` folder
- ✅ `pages/` folder
- ✅ `scripts/` folder
- ✅ `slides/` folder
- ✅ All `.json` files
- ✅ All `.md` files
- ✅ All `.ts` files
- ✅ `.gitignore` file

---

### Problem: Repository Not Showing in Vercel

**Solution:**

1. In Vercel, click **"Add New..."** → **"Project"**
2. Click **"Adjust GitHub App Permissions"**
3. You'll be redirected to GitHub
4. Scroll down to "Repository access"
5. Select **"All repositories"** OR select specific repository
6. Click **"Save"**
7. Go back to Vercel and refresh
8. Your repository should now appear

---

## 🎯 Quick Reference

### GitHub Upload Steps:
1. Create repository on GitHub.com
2. Upload files via browser
3. Commit changes

### Vercel Deployment Steps:
1. Import repository from GitHub
2. Set build command: `npm run build:01`
3. Set output directory: `src/dist`
4. Add environment variables (2 variables)
5. Click Deploy
6. Wait 2-5 minutes
7. Visit your site!

---

## 📱 Deploy Different Sessions

Want to deploy Session 02 or Session 03?

**Option 1: Create Multiple Projects**

1. In Vercel, click **"Add New..."** → **"Project"**
2. Import the same GitHub repository again
3. Name it: `faceprep-java-slides-session-02`
4. Change build command to: `npm run build:02`
5. Add same environment variables
6. Deploy!

Now you have:
- Session 01: `https://project-name.vercel.app`
- Session 02: `https://project-name-session-02.vercel.app`

**Option 2: Change Build Command**

1. Go to Vercel Dashboard
2. Click your project
3. Click "Settings"
4. Click "General"
5. Scroll to "Build & Development Settings"
6. Change build command to: `npm run build:02`
7. Click "Save"
8. Go to "Deployments" tab
9. Click "Redeploy" on latest deployment

---

## 🌟 Pro Tips

### Tip 1: Bookmark Your URLs
Save these for quick access:
- Your GitHub repo
- Your Vercel dashboard
- Your live site

### Tip 2: Enable Notifications
In Vercel settings, enable email notifications for:
- Successful deployments
- Failed deployments

### Tip 3: Use Preview Deployments
Every time you update files on GitHub, Vercel creates a preview URL. Test changes before they go live!

### Tip 4: Check Deployment Status
Vercel sends you an email when deployment completes. Check your inbox!

### Tip 5: Use Vercel Mobile App
Download Vercel mobile app to monitor deployments on the go!

---

## 📞 Need More Help?

### Vercel Support:
- Help Center: https://vercel.com/help
- Documentation: https://vercel.com/docs
- Community: https://github.com/vercel/vercel/discussions

### GitHub Support:
- Help: https://docs.github.com
- Community: https://github.community

---

## 🎉 You're Done!

**Congratulations!** You've successfully:
- ✅ Uploaded your project to GitHub (via browser)
- ✅ Deployed to Vercel (via browser)
- ✅ Configured environment variables
- ✅ Got a live URL

**No command line needed!** 🎊

---

## 📋 Summary

**What you did:**
1. Created ZIP of your project
2. Created GitHub repository
3. Uploaded files to GitHub
4. Imported to Vercel
5. Configured build settings
6. Added environment variables
7. Deployed!

**What you got:**
- Live website at Vercel URL
- Automatic deployments on every update
- Working code execution
- Professional hosting

**Share your URL and start teaching! 🚀**

---

## 🔗 Quick Links

- **Your GitHub:** https://github.com/YOUR_USERNAME/faceprep-java-slides
- **Vercel Dashboard:** https://vercel.com/dashboard
- **Your Live Site:** https://your-project.vercel.app

---

**Happy Teaching! 🎓**
