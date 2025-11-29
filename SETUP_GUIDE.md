# How to Open and Run the Sai Aqua Website

## Prerequisites

You need to install Node.js first (which includes npm). Follow these steps:

### Step 1: Install Node.js

1. Go to https://nodejs.org/
2. Download the **LTS version** (recommended)
3. Run the installer and follow the setup wizard
4. Restart your computer after installation
5. Verify installation by opening a new terminal and running:
   ```bash
   node --version
   npm --version
   ```

## Step 2: Install Project Dependencies

Once Node.js is installed, open a terminal in this folder and run:

```bash
npm install
```

This will install all required packages (Next.js, React, Prisma, etc.)

## Step 3: Set Up Environment Variables

1. Create a `.env` file in the root directory (copy from `.env.example` if it exists)
2. Add the following variables:

```env
# Database - You need a PostgreSQL database
# Option 1: Local PostgreSQL
DATABASE_URL="postgresql://username:password@localhost:5432/sai_aqua_db?schema=public"

# Option 2: Free cloud database (recommended for testing)
# Use services like:
# - Supabase (https://supabase.com) - Free tier available
# - Railway (https://railway.app) - Free tier available
# - Neon (https://neon.tech) - Free tier available
# They will provide a connection string like:
# DATABASE_URL="postgresql://user:pass@host:5432/dbname"

# NextAuth Configuration
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="your-random-secret-key-here"
# Generate a secret: openssl rand -base64 32

# Stripe (Optional - for payments)
# Get keys from https://stripe.com
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY="pk_test_..."
STRIPE_SECRET_KEY="sk_test_..."
STRIPE_WEBHOOK_SECRET="whsec_..."
```

### Quick Database Setup Options:

**Option A: Use Supabase (Easiest - Free)**
1. Go to https://supabase.com
2. Sign up for free account
3. Create a new project
4. Go to Settings > Database
5. Copy the connection string
6. Paste it as `DATABASE_URL` in your `.env` file

**Option B: Use Local PostgreSQL**
1. Download PostgreSQL from https://www.postgresql.org/download/
2. Install and set up a database
3. Use the connection string format shown above

## Step 4: Set Up Database

Run these commands in order:

```bash
# Generate Prisma client
npm run db:generate

# Push schema to database
npm run db:push

# Seed database with sample data
npm run db:seed
```

This will create all tables and add sample products.

## Step 5: Start the Development Server

```bash
npm run dev
```

The website will be available at: **http://localhost:3000**

## Step 6: Access the Website

1. Open your browser
2. Go to: `http://localhost:3000`
3. You should see the Sai Aqua homepage!

## Default Login Credentials

After seeding the database:
- **Admin Email:** admin@saiaqua.com
- **Admin Password:** admin123

## Troubleshooting

### If you get "npm is not recognized"
- Make sure Node.js is installed
- Restart your terminal/computer after installing Node.js
- Check if Node.js is in your system PATH

### If you get database connection errors
- Verify your DATABASE_URL is correct
- Make sure your database server is running
- Check if the database exists

### If you get port 3000 already in use
- Close other applications using port 3000
- Or change the port: `npm run dev -- -p 3001`

## Production Deployment

For production deployment:
1. Build the project: `npm run build`
2. Start production server: `npm start`

Or deploy to Vercel (recommended for Next.js):
1. Push code to GitHub
2. Import project in Vercel
3. Add environment variables
4. Deploy!

## Need Help?

Check the main README.md file for more detailed information.

