# 🔑 Environment Variables Guide

## ✅ Correct Environment Variable for Your Project

Your project uses **OneCompiler API** for code execution.

---

## 📝 Required Environment Variable

### **VITE_ONECOMPILER_API_KEY**

**What it is:**
- Your OneCompiler API key
- Used to authenticate requests to OneCompiler API
- Allows code execution for 70+ programming languages

**Current Value:**
```
oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c
```

**Where it's used:**
- In `src/vite.config.ts` - Adds `x-api-key` header to OneCompiler API requests
- Proxies requests from `/oc-api/*` to `https://api.onecompiler.com/*`

---

## 🚀 For Vercel Deployment

When deploying to Vercel, add **ONLY THIS ONE** environment variable:

### In Vercel Dashboard:

**Variable:**
```
Key:   VITE_ONECOMPILER_API_KEY
Value: oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c
```

**Environments to enable:**
- ✅ Production
- ✅ Preview
- ✅ Development

---

## 🔄 How It Works

### Development (Local):

```
User Browser
    ↓
JavaRunner Component
    ↓
POST /oc-api/v1/run
    ↓
Vite Dev Server (src/vite.config.ts)
    ↓ (adds x-api-key: VITE_ONECOMPILER_API_KEY)
OneCompiler API (https://api.onecompiler.com/v1/run)
    ↓
Compiles & Runs Code
    ↓
Returns Output
```

### Production (Vercel):

```
User Browser
    ↓
JavaRunner Component
    ↓
POST /oc-api/v1/run
    ↓
Vercel Rewrites (vercel.json)
    ↓
Vercel Serverless Function (api/run.js)
    ↓ (adds x-api-key: VITE_ONECOMPILER_API_KEY)
OneCompiler API (https://api.onecompiler.com/v1/run)
    ↓
Compiles & Runs Code
    ↓
Returns Output
```

---

## 📋 Configuration Files

### 1. `.env.local` (Local Development)
```env
VITE_ONECOMPILER_API_KEY=oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c
```

### 2. `src/vite.config.ts` (Vite Proxy)
```typescript
'/oc-api': {
  target: 'https://api.onecompiler.com',
  changeOrigin: true,
  rewrite: (path) => path.replace(/^\/oc-api/, ''),
  configure: (proxy, options) => {
    proxy.on('proxyReq', (proxyReq, req, res) => {
      if (env.VITE_ONECOMPILER_API_KEY) {
        proxyReq.setHeader('x-api-key', env.VITE_ONECOMPILER_API_KEY)
      }
    })
  }
}
```

### 3. `vercel.json` (Vercel Rewrites)
```json
{
  "rewrites": [
    { "source": "/oc-api/(.*)", "destination": "/api/run" }
  ]
}
```

### 4. `api/run.js` (Serverless Function)
```javascript
const apiKey = process.env.VITE_ONECOMPILER_API_KEY

const response = await fetch('https://api.onecompiler.com/v1/run', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'x-api-key': apiKey
  },
  body: JSON.stringify({ code, input, language })
})
```

---

## ⚠️ Important Notes

### ❌ DO NOT USE THESE (They are NOT in your project):
- ~~`VITE_EXECUTION_API_URL`~~ - Not used
- ~~`VITE_EXECUTION_API_KEY`~~ - Not used

### ✅ ONLY USE THIS:
- `VITE_ONECOMPILER_API_KEY` - This is the correct one!

---

## 🧪 Testing

### Test Locally:
```bash
# Make sure .env.local has the API key
npm run dev:01

# Try running code in the browser
# If it works, your API key is correct!
```

### Test on Vercel:
1. Deploy to Vercel
2. Add `VITE_ONECOMPILER_API_KEY` in Vercel dashboard
3. Visit your site
4. Try running code
5. If output appears, it's working!

---

## 🔍 Troubleshooting

### Problem: Code execution doesn't work

**Check 1: Is the environment variable set?**
- Local: Check `.env.local` file
- Vercel: Check Settings → Environment Variables

**Check 2: Is the variable name correct?**
- Must be exactly: `VITE_ONECOMPILER_API_KEY`
- Not: `VITE_EXECUTION_API_KEY` or anything else

**Check 3: Is the API key valid?**
- Current key: `oc_44p2rak7p_44p2rak88_873f73ecc8b6756b8fc0f923f3a4eb50292d920a60132c6c`
- Get a new key from: https://onecompiler.com/

**Check 4: Check browser console**
- Press F12
- Look for errors
- Check Network tab for failed requests

---

## 🔐 Security Notes

### ⚠️ API Key Exposure

**Important:** Your API key is currently in `.env.local` which is:
- ✅ Ignored by Git (in `.gitignore`)
- ✅ Not uploaded to GitHub
- ✅ Only used locally

**For Vercel:**
- ✅ Set as environment variable in Vercel dashboard
- ✅ Not visible in your code
- ✅ Secure

**Never:**
- ❌ Commit `.env.local` to Git
- ❌ Share your API key publicly
- ❌ Hardcode API key in source files

---

## 📚 OneCompiler API

### What is OneCompiler?
- Online code execution platform
- Supports 70+ programming languages
- Provides API for code execution
- Free tier available

### API Endpoint:
```
https://api.onecompiler.com/v1/run
```

### Request Format:
```json
{
  "language": "java",
  "code": "public class Main { ... }",
  "stdin": "input data"
}
```

### Response Format:
```json
{
  "stdout": "output",
  "stderr": "errors",
  "executionTime": "123ms"
}
```

---

## ✅ Quick Reference

**For Local Development:**
```env
# .env.local
VITE_ONECOMPILER_API_KEY=your_api_key_here
```

**For Vercel Deployment:**
```
Settings → Environment Variables → Add
Key: VITE_ONECOMPILER_API_KEY
Value: your_api_key_here
Environments: Production, Preview, Development
```

**That's it! Just ONE environment variable! 🎉**

---

## 🆘 Need Help?

If code execution still doesn't work:

1. **Check the API key is correct**
2. **Verify it's set in Vercel**
3. **Check browser console for errors**
4. **Check Vercel function logs**
5. **Try redeploying**

---

**Remember: Only `VITE_ONECOMPILER_API_KEY` is needed! 🔑**
