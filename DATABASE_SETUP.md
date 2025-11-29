# Database Setup Guide

## You Need a PostgreSQL Database

The website requires a PostgreSQL database. Here's the easiest way to get one for FREE:

## Option 1: Supabase (Recommended - Free & Easy)

1. **Go to Supabase:**
   - Visit: https://supabase.com
   - Click "Start your project"

2. **Sign up:**
   - Use your email or GitHub account
   - It's completely free

3. **Create a new project:**
   - Click "New Project"
   - Choose an organization (or create one)
   - Fill in:
     - **Name:** sai-aqua (or any name)
     - **Database Password:** Create a strong password (SAVE THIS!)
     - **Region:** Choose closest to you
   - Click "Create new project"
   - Wait 2-3 minutes for setup

4. **Get your connection string:**
   - Once project is ready, go to **Settings** (gear icon)
   - Click **Database**
   - Scroll to **Connection string**
   - Select **URI** tab
   - Copy the connection string
   - It looks like: `postgresql://postgres.xxxxx:[YOUR-PASSWORD]@aws-0-us-east-1.pooler.supabase.com:6543/postgres`

5. **Update .env file:**
   - Open `.env` file in this folder
   - Find the line: `DATABASE_URL="..."`
   - Replace it with your Supabase connection string
   - Make sure to replace `[YOUR-PASSWORD]` with the password you created
   - Save the file

## Option 2: Other Free Database Services

- **Railway:** https://railway.app (Free tier)
- **Neon:** https://neon.tech (Free tier)
- **Render:** https://render.com (Free tier)

## Option 3: Local PostgreSQL

If you have PostgreSQL installed locally:
```
DATABASE_URL="postgresql://username:password@localhost:5432/sai_aqua_db?schema=public"
```

## After Setting Up Database

1. Make sure `.env` file has the correct `DATABASE_URL`
2. Run `start-website.bat` again
3. It will automatically set up the database tables

## Need Help?

- Make sure the connection string is correct
- Check that your database password is correct
- Ensure your database server is accessible
- Try the connection string in a database tool first

