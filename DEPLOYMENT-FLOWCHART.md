# 📊 Vercel Deployment Flowchart

## 🎯 Complete Deployment Process

```
┌─────────────────────────────────────────────────────────────┐
│                    START HERE                                │
│              Your Local Project Files                        │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 1: Initialize Git Repository                          │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Commands:                                            │  │
│  │  $ git init                                           │  │
│  │  $ git add .                                          │  │
│  │  $ git commit -m "Initial commit"                    │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 2: Create GitHub Repository                           │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  1. Go to https://github.com/new                     │  │
│  │  2. Name: faceprep-java-slides                       │  │
│  │  3. DO NOT initialize with README                    │  │
│  │  4. Click "Create repository"                        │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 3: Push to GitHub                                     │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Commands:                                            │  │
│  │  $ git remote add origin <YOUR_REPO_URL>             │  │
│  │  $ git branch -M main                                │  │
│  │  $ git push -u origin main                           │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 4: Sign Up for Vercel                                 │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  1. Go to https://vercel.com                         │  │
│  │  2. Click "Sign Up"                                  │  │
│  │  3. Choose "Continue with GitHub"                    │  │
│  │  4. Authorize Vercel                                 │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 5: Import Project                                     │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  1. Click "Add New..." → "Project"                   │  │
│  │  2. Find your repository                             │  │
│  │  3. Click "Import"                                   │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 6: Configure Build Settings                           │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Framework Preset: Other                             │  │
│  │  Build Command: npm run build:01                     │  │
│  │  Output Directory: src/dist                          │  │
│  │  Install Command: npm install                        │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 7: Add Environment Variables                          │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Variable 1:                                         │  │
│  │  Name: VITE_EXECUTION_API_URL                        │  │
│  │  Value: http://136.111.214.182:3000/run              │  │
│  │                                                       │  │
│  │  Variable 2:                                         │  │
│  │  Name: VITE_EXECUTION_API_KEY                        │  │
│  │  Value: oc_44p2rak7p_...                             │  │
│  │                                                       │  │
│  │  ✓ Enable for: Production, Preview, Development     │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  STEP 8: Deploy!                                            │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Click the "Deploy" button                           │  │
│  │  Wait 2-5 minutes...                                 │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
                    ┌──────┴──────┐
                    │   Success?   │
                    └──────┬──────┘
                           │
              ┌────────────┼────────────┐
              │                         │
             YES                       NO
              │                         │
              ↓                         ↓
┌─────────────────────────┐  ┌─────────────────────────┐
│  🎉 DEPLOYMENT SUCCESS  │  │  ❌ BUILD FAILED        │
│                         │  │                         │
│  Your site is live at:  │  │  Check:                 │
│  https://your-project   │  │  • Build logs           │
│  .vercel.app            │  │  • Node.js version      │
│                         │  │  • Environment vars     │
│  ✅ Test the site       │  │  • Dependencies         │
│  ✅ Run Java code       │  │                         │
│  ✅ Share the URL       │  │  Fix issues and retry   │
└─────────────────────────┘  └─────────────────────────┘
```

---

## 🔄 Continuous Deployment Flow

```
┌─────────────────────────────────────────────────────────────┐
│  Developer Makes Changes Locally                             │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  $ git add .                                                 │
│  $ git commit -m "Update slides"                            │
│  $ git push                                                  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  GitHub Receives Push                                        │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  Vercel Detects Changes (Webhook)                           │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  Vercel Automatically:                                       │
│  1. Clones repository                                        │
│  2. Installs dependencies                                    │
│  3. Runs build command                                       │
│  4. Deploys to CDN                                           │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  🎉 New Version Live!                                        │
│  • Production URL updated                                    │
│  • Preview URL created                                       │
│  • Old version still accessible                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🏗️ Build Process Flow

```
┌─────────────────────────────────────────────────────────────┐
│  Vercel Build Server                                         │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  1. Clone Repository from GitHub                             │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  2. Install Dependencies                                     │
│     $ npm install                                            │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  3. Load Environment Variables                               │
│     • VITE_EXECUTION_API_URL                                │
│     • VITE_EXECUTION_API_KEY                                │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  4. Run Build Command                                        │
│     $ npm run build:01                                       │
│     ↓                                                        │
│     node scripts/slidev-deck.mjs build src/01-...md         │
│     ↓                                                        │
│     Slidev builds presentation                               │
│     ↓                                                        │
│     Vite bundles assets                                      │
│     ↓                                                        │
│     Output to src/dist/                                      │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  5. Deploy Static Files                                      │
│     • HTML, CSS, JS → Vercel CDN                            │
│     • Assets → Edge Network                                  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  6. Deploy Serverless Functions                              │
│     • api/run.js → Vercel Functions                         │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  7. Generate Deployment URL                                  │
│     https://your-project-abc123.vercel.app                   │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  ✅ Build Complete!                                          │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔌 Code Execution Flow (Runtime)

```
┌─────────────────────────────────────────────────────────────┐
│  User Browser                                                │
│  https://your-project.vercel.app                             │
└─────────────────────────────────────────────────────────────┘
                           │
                           │ User writes Java code
                           │ Clicks "Run Code"
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  JavaRunner.vue Component                                    │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  const payload = {                                    │  │
│  │    language: 'java',                                  │  │
│  │    stdin: input.value,                                │  │
│  │    files: [{ name: 'Main.java', content: code }]     │  │
│  │  }                                                    │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           │ POST /oc-api/v1/run
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  Vercel Serverless Function                                  │
│  /api/run.js                                                 │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  1. Receives request                                  │  │
│  │  2. Adds headers:                                     │  │
│  │     - Content-Type: application/json                 │  │
│  │     - x-api-key: VITE_EXECUTION_API_KEY              │  │
│  │  3. Forwards to execution API                        │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           │ HTTP POST with API key
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  Remote Execution API                                        │
│  http://136.111.214.182:3000/run                             │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  1. Validates API key                                 │  │
│  │  2. Creates temporary directory                       │  │
│  │  3. Writes Main.java file                             │  │
│  │  4. Compiles: javac Main.java                         │  │
│  │  5. Executes: java Main                               │  │
│  │  6. Captures stdout/stderr                            │  │
│  │  7. Measures execution time                           │  │
│  │  8. Cleans up temp files                              │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           │ JSON Response
                           │ { stdout, stderr, executionTime }
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  Vercel Serverless Function                                  │
│  /api/run.js                                                 │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Returns response to browser                          │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           │ JSON Response
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  JavaRunner.vue Component                                    │
│  ┌───────────────────────────────────────────────────────┐  │
│  │  Displays output in console panel                    │  │
│  │  Shows execution time                                 │  │
│  │  Highlights errors if any                             │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                           │
                           ↓
┌─────────────────────────────────────────────────────────────┐
│  User sees output in browser                                 │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 Decision Tree: Which Session to Deploy?

```
                    ┌──────────────────┐
                    │  Which session   │
                    │  do you want to  │
                    │     deploy?      │
                    └────────┬─────────┘
                             │
              ┌──────────────┼──────────────┐
              │              │              │
         Session 01     Session 02     Session 03
              │              │              │
              ↓              ↓              ↓
    ┌─────────────┐  ┌─────────────┐  ┌─────────────┐
    │ Build:      │  │ Build:      │  │ Build:      │
    │ npm run     │  │ npm run     │  │ npm run     │
    │ build:01    │  │ build:02    │  │ build:03    │
    └─────────────┘  └─────────────┘  └─────────────┘
              │              │              │
              └──────────────┼──────────────┘
                             │
                             ↓
                    ┌──────────────────┐
                    │  Want to deploy  │
                    │  all sessions?   │
                    └────────┬─────────┘
                             │
                    ┌────────┴────────┐
                   YES               NO
                    │                 │
                    ↓                 ↓
         ┌──────────────────┐  ┌──────────────────┐
         │ Create 3 Vercel  │  │ Deploy single    │
         │ projects, each   │  │ session only     │
         │ with different   │  │                  │
         │ build command    │  │ Simpler setup    │
         └──────────────────┘  └──────────────────┘
```

---

## 🔍 Troubleshooting Decision Tree

```
                    ┌──────────────────┐
                    │  Is deployment   │
                    │   successful?    │
                    └────────┬─────────┘
                             │
                    ┌────────┴────────┐
                   YES               NO
                    │                 │
                    ↓                 ↓
         ┌──────────────────┐  ┌──────────────────┐
         │  Does code       │  │  Check build     │
         │  execution work? │  │  logs in Vercel  │
         └────────┬─────────┘  └────────┬─────────┘
                  │                      │
         ┌────────┴────────┐            │
        YES               NO             │
         │                 │             │
         ↓                 ↓             ↓
    ┌────────┐    ┌──────────────┐  ┌──────────────┐
    │ 🎉     │    │ Check env    │  │ Common       │
    │ ALL    │    │ variables:   │  │ issues:      │
    │ GOOD!  │    │              │  │              │
    └────────┘    │ • API URL    │  │ • Node ver   │
                  │ • API Key    │  │ • Missing    │
                  │              │  │   deps       │
                  │ Check logs   │  │ • Syntax     │
                  │ in Vercel    │  │   errors     │
                  └──────────────┘  └──────────────┘
```

---

## 📋 Quick Reference Commands

```bash
# Git Setup
git init
git add .
git commit -m "Initial commit"
git remote add origin <URL>
git push -u origin main

# Local Testing
npm install
npm run dev:01
npm run build:01

# Continuous Deployment
git add .
git commit -m "Update"
git push  # Auto-deploys to Vercel
```

---

**Use this flowchart as a visual guide during deployment!**
