# Deploy Your Sai Aqua Website - Step by Step Guide

## Option 1: Deploy to Vercel (Easiest - Recommended)

### Step 1: Create GitHub Account (if you don't have one)
1. Go to https://github.com
2. Sign up for free account
3. Verify your email

### Step 2: Create GitHub Repository
1. Go to https://github.com/new
2. Repository name: `sai-aqua-website` (or any name)
3. Make it **Public** (free hosting requires public repo)
4. Click "Create repository"

### Step 3: Push Your Code to GitHub

**In your project folder, run these commands:**

```bash
# Initialize git (if not done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - Sai Aqua website"

# Connect to GitHub (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/sai-aqua-website.git

# Push to GitHub
git branch -M main
git push -u origin main
```

### Step 4: Deploy to Vercel
1. Go to https://vercel.com
2. Click "Sign Up" and sign in with GitHub
3. Click "Add New Project"
4. Import your repository: `sai-aqua-website`
5. Vercel will auto-detect Next.js
6. **Important:** Add Environment Variables:
   - `DATABASE_URL` - You'll need a production database (see below)
   - `NEXTAUTH_URL` - Your Vercel URL (auto-filled)
   - `NEXTAUTH_SECRET` - Generate a random string
7. Click "Deploy"
8. Wait 2-3 minutes
9. Your website will be live at: `https://your-site.vercel.app`

---

## Option 2: Use Vercel CLI (Faster)

### Install Vercel CLI:
```bash
npm install -g vercel
```

### Deploy:
```bash
vercel
```

Follow the prompts. It will ask you to:
1. Login to Vercel
2. Link to project
3. Deploy

---

## Database Setup for Production

For production, you need a real database (not SQLite). Options:

### Option A: Supabase (Free - Recommended)
1. Go to https://supabase.com
2. Create account and project
3. Get connection string from Settings > Database
4. Use PostgreSQL connection string (not SQLite)

### Option B: Railway PostgreSQL (Free tier)
1. Go to https://railway.app
2. Create PostgreSQL database
3. Get connection string
4. Use it in Vercel environment variables

---

## Environment Variables for Production

In Vercel, add these environment variables:

```
DATABASE_URL=postgresql://... (from Supabase/Railway)
NEXTAUTH_URL=https://your-site.vercel.app
NEXTAUTH_SECRET=your-random-secret-here
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY= (if using Stripe)
STRIPE_SECRET_KEY= (if using Stripe)
```

---

## After Deployment

1. Run database migrations on Vercel
2. Seed the database (you may need to do this manually)
3. Your website will be live!

---

## Quick Deploy Script

I've created `deploy-to-vercel.cmd` - double-click it to deploy!

