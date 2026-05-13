# 🚀 Quick Start - Deploy to Vercel in 5 Minutes

## Option 1: Automated Setup (Recommended)

Run the deployment helper script:

```powershell
# In PowerShell
.\deploy.ps1
```

This script will:
- ✅ Check prerequisites (Git, Node.js)
- ✅ Initialize Git repository
- ✅ Create initial commit
- ✅ Help you connect to GitHub
- ✅ Guide you through Vercel setup

---

## Option 2: Manual Setup

### 1️⃣ Initialize Git & Push to GitHub (5 commands)

```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

### 2️⃣ Deploy to Vercel (Click & Configure)

1. **Go to:** https://vercel.com/new
2. **Import** your GitHub repository
3. **Configure:**
   - Build Command: `npm run build:01`
   - Output Directory: `src/dist`
4. **Add Environment Variables:**
   ```
   VITE_EXECUTION_API_URL = your_api_url
   VITE_EXECUTION_API_KEY = your_api_key
   ```
5. **Click Deploy** 🚀

### 3️⃣ Done! 🎉

Your site will be live at: `https://your-project.vercel.app`

---

## 📋 What You Need

- [ ] GitHub account
- [ ] Vercel account (free)
- [ ] Your execution API URL
- [ ] Your execution API key

---

## 🆘 Troubleshooting

**Problem:** Build fails
- **Solution:** Check Node.js version (need >= 22.0)

**Problem:** Code execution doesn't work
- **Solution:** Verify environment variables are set correctly

**Problem:** 404 errors
- **Solution:** Check `vercel.json` configuration

---

## 📚 Need More Details?

See **DEPLOYMENT.md** for comprehensive step-by-step instructions.

---

## 🎯 Quick Commands Reference

```bash
# Local development
npm run dev:01          # Run Session 01
npm run dev:02          # Run Session 02

# Build for production
npm run build:01        # Build Session 01
npm run build:02        # Build Session 02

# Git commands
git add .               # Stage changes
git commit -m "msg"     # Commit changes
git push                # Push to GitHub (auto-deploys to Vercel)
```

---

## 🌟 Pro Tips

1. **Multiple Sessions:** Create separate Vercel projects for each session
2. **Custom Domain:** Add your domain in Vercel settings
3. **Preview Deployments:** Every branch push creates a preview URL
4. **Rollback:** Easy rollback to previous deployments in Vercel dashboard

---

## ✅ Deployment Checklist

- [ ] Git initialized
- [ ] Code on GitHub
- [ ] Vercel account created
- [ ] Project imported
- [ ] Environment variables added
- [ ] First deployment successful
- [ ] Site tested and working

---

**That's it! You're live! 🎉**
