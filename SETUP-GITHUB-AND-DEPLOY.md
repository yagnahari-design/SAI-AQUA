# Setup GitHub and Deploy - Step by Step

## Vercel needs your code on GitHub first. Here's how:

---

## METHOD 1: Using GitHub Desktop (EASIEST - No Command Line!)

### Step 1: Install GitHub Desktop
1. Go to: https://desktop.github.com
2. Download and install GitHub Desktop
3. Sign in with your GitHub account (or create one at github.com)

### Step 2: Create Repository on GitHub
1. Go to: https://github.com/new
2. Repository name: `sai-aqua-website`
3. Make it **Public** (required for free Vercel)
4. **DO NOT** check "Add README" or any other options
5. Click "Create repository"

### Step 3: Upload Your Code
1. Open GitHub Desktop
2. Click "File" → "Add Local Repository"
3. Click "Choose" and select: `C:\Users\hari\ro website`
4. Click "Publish repository"
5. Make sure it's **Public**
6. Click "Publish repository" button
7. Wait for upload to complete

### Step 4: Get Your GitHub URL
After publishing, you'll see your repository URL like:
```
https://github.com/YOUR_USERNAME/sai-aqua-website
```

**Copy this URL!**

### Step 5: Deploy to Vercel
1. Go back to Vercel
2. Paste your GitHub URL: `https://github.com/YOUR_USERNAME/sai-aqua-website`
3. Click "Import"
4. Add environment variables (see below)
5. Click "Deploy"

---

## METHOD 2: Using Git Command Line

### Step 1: Install Git
1. Go to: https://git-scm.com/download/win
2. Download and install Git for Windows
3. Restart your computer

### Step 2: Create Repository on GitHub
1. Go to: https://github.com/new
2. Repository name: `sai-aqua-website`
3. Make it **Public**
4. Click "Create repository" (don't add README)

### Step 3: Upload Code
Open terminal in your project folder and run:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/sai-aqua-website.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username!

### Step 4: Use URL in Vercel
Your GitHub URL will be:
```
https://github.com/YOUR_USERNAME/sai-aqua-website
```

---

## METHOD 3: Direct Upload (Alternative)

If you can't use Git, try:

1. Go to: https://github.com/new
2. Create repository
3. Use GitHub's web interface to upload files
4. Or use: https://github.com/upload (if available)

---

## Environment Variables for Vercel

When deploying, add these:

1. **DATABASE_URL**
   - Get from Supabase (see below)
   - Format: `postgresql://postgres.xxxxx:password@host:5432/postgres`

2. **NEXTAUTH_URL**
   - Auto-filled by Vercel (your Vercel URL)

3. **NEXTAUTH_SECRET**
   - Any random string: `my-secret-key-12345`

---

## Get Free Database (Supabase)

1. Go to: https://supabase.com
2. Sign up (free)
3. Create new project
4. Go to: Settings → Database
5. Copy "Connection string" → URI
6. Use it as DATABASE_URL in Vercel

---

## Quick Summary

1. ✅ Create GitHub account (github.com)
2. ✅ Create repository (make it Public)
3. ✅ Upload code (GitHub Desktop or Git)
4. ✅ Copy GitHub URL
5. ✅ Paste in Vercel
6. ✅ Add DATABASE_URL
7. ✅ Deploy!
8. ✅ Get your website URL!

---

## Your Final Website URL

After deployment, you'll get:
```
https://sai-aqua-website.vercel.app
```
(or similar - Vercel will show you the exact URL)

---

**RECOMMENDED: Use Method 1 (GitHub Desktop) - It's the easiest!**

