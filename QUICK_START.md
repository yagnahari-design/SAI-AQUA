# Quick Start Guide - Sai Aqua Website

## ⚠️ IMPORTANT: Install Node.js First!

Before running anything, you **MUST** install Node.js:

1. **Download Node.js:**
   - Go to: https://nodejs.org/
   - Click "Download Node.js (LTS)" - this is the recommended version
   - Run the installer

2. **Restart your computer** after installation

3. **Verify installation:**
   - Open a new terminal/command prompt
   - Type: `node --version`
   - You should see a version number (like v20.x.x)

## 🚀 Quick Setup (After Node.js is Installed)

### Option 1: Use the Setup Script (Easiest)

1. Double-click `setup.bat` in this folder
2. Follow the prompts
3. The script will:
   - Install all dependencies
   - Set up the database
   - Seed sample data

### Option 2: Manual Setup

Open a terminal in this folder and run these commands one by one:

```bash
# 1. Install dependencies
npm install

# 2. Set up database (you need a PostgreSQL database first)
# Get free database from: https://supabase.com
# Then update DATABASE_URL in .env file

# 3. Generate Prisma client
npm run db:generate

# 4. Create database tables
npm run db:push

# 5. Add sample data
npm run db:seed

# 6. Start the website
npm run dev
```

## 📋 Database Setup (Required)

You need a PostgreSQL database. **Easiest option - Supabase (Free):**

1. Go to https://supabase.com
2. Sign up (free account)
3. Click "New Project"
4. Fill in project details
5. Wait for project to be created
6. Go to **Settings** → **Database**
7. Find "Connection string" → **URI**
8. Copy the connection string
9. Open `.env` file in this folder
10. Replace the `DATABASE_URL` value with your Supabase connection string

Example:
```
DATABASE_URL="postgresql://postgres.xxxxx:[YOUR-PASSWORD]@aws-0-us-east-1.pooler.supabase.com:6543/postgres"
```

## 🎯 Start the Website

Once everything is set up:

```bash
npm run dev
```

Then open your browser and go to: **http://localhost:3000**

## 🔑 Default Login

After seeding the database:
- **Email:** admin@saiaqua.com
- **Password:** admin123

## ❓ Need Help?

If you get errors:
1. Make sure Node.js is installed and you restarted your computer
2. Check that your DATABASE_URL in `.env` is correct
3. Make sure your database is accessible
4. Check the full SETUP_GUIDE.md for detailed troubleshooting

