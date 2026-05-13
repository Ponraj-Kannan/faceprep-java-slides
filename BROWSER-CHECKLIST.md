# ✅ Browser-Only Deployment Checklist

## Use this checklist while deploying via browser!

---

## 📦 PART 1: Prepare Files

- [ ] Open File Explorer
- [ ] Navigate to: `d:\faceprep-slidev-4-main\faceprep-slidev-4-main`
- [ ] **Option A:** Create ZIP file of the folder
- [ ] **Option B:** Keep folder ready to drag files

---

## 🐙 PART 2: GitHub Upload

### Create Repository
- [ ] Go to https://github.com
- [ ] Log in to your account
- [ ] Click **"+"** → **"New repository"**
- [ ] Name: `faceprep-java-slides`
- [ ] Description: "Interactive Java training slides"
- [ ] Choose Public or Private
- [ ] ✅ Check **"Add a README file"**
- [ ] ✅ Add .gitignore → Select **"Node"**
- [ ] Click **"Create repository"**

### Upload Files
- [ ] Click **"Add file"** → **"Upload files"**
- [ ] Drag and drop your files/ZIP
- [ ] Wait for upload to complete
- [ ] Commit message: "Initial commit"
- [ ] Click **"Commit changes"**
- [ ] Verify all files are uploaded

**✅ GitHub Done!**

---

## 🚀 PART 3: Vercel Deployment

### Import Project
- [ ] Go to https://vercel.com
- [ ] Log in to your account
- [ ] Click **"Add New..."** → **"Project"**
- [ ] Find your repository: `faceprep-java-slides`
- [ ] Click **"Import"**

### Configure Settings
- [ ] Project Name: `faceprep-java-slides` (or leave default)
- [ ] Framework Preset: **"Other"**
- [ ] Root Directory: `./` (leave default)

### Build Settings
- [ ] Click **"Override"** for Build Command
- [ ] Build Command: `npm run build:01`
- [ ] Click **"Override"** for Output Directory
- [ ] Output Directory: `src/dist`
- [ ] Install Command: `npm install` (default)

### Environment Variables

**Variable 1:**
- [ ] Key: `VITE_EXECUTION_API_URL`
- [ ] Value: `http://136.111.214.182:3000/run`
- [ ] ✅ Production
- [ ] ✅ Preview
- [ ] ✅ Development
- [ ] Click **"Add"**

**Variable 2:**
- [ ] Key: `VITE_EXECUTION_API_KEY`
- [ ] Value: `oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c`
- [ ] ✅ Production
- [ ] ✅ Preview
- [ ] ✅ Development
- [ ] Click **"Add"**

### Deploy
- [ ] Verify both environment variables are added
- [ ] Scroll to bottom
- [ ] Click **"Deploy"** button
- [ ] Wait 2-5 minutes
- [ ] Watch the build logs (optional)

**✅ Deployment Done!**

---

## 🧪 PART 4: Test Your Site

### Basic Tests
- [ ] Click **"Visit"** button
- [ ] Site loads without errors
- [ ] Slides display correctly
- [ ] Images load properly
- [ ] Navigation works (arrow keys or click)

### Code Execution Test
- [ ] Find a slide with code editor
- [ ] Code editor (Monaco) appears
- [ ] Can type in the editor
- [ ] Write test code:
  ```java
  public class Main {
      public static void main(String[] args) {
          System.out.println("Hello World!");
      }
  }
  ```
- [ ] Click **"Run Code"** button
- [ ] Output appears: `Hello World!`
- [ ] No errors in console (Press F12 to check)

**✅ Everything Works!**

---

## 📝 Important Information to Save

Write down these URLs:

**GitHub Repository:**
```
https://github.com/YOUR_USERNAME/faceprep-java-slides
```

**Vercel Dashboard:**
```
https://vercel.com/YOUR_USERNAME/faceprep-java-slides
```

**Live Site URL:**
```
https://your-project-name.vercel.app
```

---

## 🎯 Quick Troubleshooting

### If Build Fails:
- [ ] Check build logs in Vercel
- [ ] Verify `package.json` was uploaded
- [ ] Verify `vercel.json` was uploaded
- [ ] Check build command: `npm run build:01`
- [ ] Check output directory: `src/dist`

### If Code Execution Fails:
- [ ] Go to Vercel → Settings → Environment Variables
- [ ] Verify both variables exist
- [ ] Check variable names (no typos)
- [ ] Redeploy: Deployments → ... → Redeploy

### If Repository Not Showing:
- [ ] Click "Adjust GitHub App Permissions"
- [ ] Grant Vercel access to repositories
- [ ] Refresh Vercel page

---

## 🔄 How to Update Later

### Update Files:
- [ ] Go to GitHub repository
- [ ] Click file to edit OR upload new files
- [ ] Make changes
- [ ] Commit changes
- [ ] Vercel auto-deploys! (wait 2-3 minutes)

### Check Deployment Status:
- [ ] Go to Vercel Dashboard
- [ ] Click "Deployments" tab
- [ ] See latest deployment status
- [ ] Click deployment to see logs

---

## 🎉 Success Indicators

You're successful when you see:

✅ **GitHub:**
- All files uploaded
- Repository is public/private as intended
- Can see files in browser

✅ **Vercel:**
- Build completed successfully
- Status shows "Ready"
- Visit button works

✅ **Live Site:**
- Site loads
- Slides render
- Code editor works
- Code execution works
- No console errors

---

## 📊 Deployment Summary

| Step | Platform | Time | Status |
|------|----------|------|--------|
| 1. Prepare Files | Local | 2 min | [ ] |
| 2. Create Repo | GitHub | 1 min | [ ] |
| 3. Upload Files | GitHub | 3 min | [ ] |
| 4. Import Project | Vercel | 1 min | [ ] |
| 5. Configure | Vercel | 3 min | [ ] |
| 6. Deploy | Vercel | 3 min | [ ] |
| 7. Test | Browser | 2 min | [ ] |
| **Total** | | **~15 min** | [ ] |

---

## 🌟 Pro Tips

- [ ] Bookmark your GitHub repo
- [ ] Bookmark your Vercel dashboard
- [ ] Bookmark your live site
- [ ] Enable email notifications in Vercel
- [ ] Test locally before uploading (optional)
- [ ] Keep your API key secure
- [ ] Don't upload `node_modules` folder

---

## 📞 Help Resources

**If you get stuck:**

1. **Read:** `BROWSER-DEPLOYMENT.md` (detailed guide)
2. **Check:** Vercel build logs
3. **Verify:** Environment variables
4. **Test:** Locally first (optional)
5. **Ask:** Vercel support or GitHub community

---

## ✨ You're Ready!

**Follow this checklist step by step, and you'll have your site live in ~15 minutes!**

**Good luck! 🚀**

---

## 📋 Print This Checklist

**Tip:** Print this page or keep it open in another tab while deploying!

---

**Last Updated:** Today
**Estimated Time:** 15 minutes
**Difficulty:** Easy (No coding required!)
