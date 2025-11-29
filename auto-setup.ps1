# Automated Setup Script for Sai Aqua Website
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Automated Setup - Sai Aqua Website" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Refresh PATH
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Check if Node.js is available
$nodePath = "C:\Program Files\nodejs\npm.cmd"
if (-not (Test-Path $nodePath)) {
    Write-Host "ERROR: Node.js not found!" -ForegroundColor Red
    Write-Host "Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    pause
    exit 1
}

# Step 1: Install dependencies
Write-Host "[1/5] Installing dependencies (this takes 2-5 minutes)..." -ForegroundColor Yellow
& $nodePath install
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install dependencies" -ForegroundColor Red
    pause
    exit 1
}
Write-Host "✓ Dependencies installed" -ForegroundColor Green
Write-Host ""

# Step 2: Generate Prisma client
Write-Host "[2/5] Generating Prisma client..." -ForegroundColor Yellow
& $nodePath run db:generate
Write-Host "✓ Prisma client generated" -ForegroundColor Green
Write-Host ""

# Step 3: Create .env if it doesn't exist
if (-not (Test-Path ".env")) {
    Write-Host "[3/5] Creating .env file..." -ForegroundColor Yellow
    @"
DATABASE_URL="postgresql://user:password@localhost:5432/sai_aqua_db?schema=public"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="sai-aqua-dev-secret-key-12345"
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=""
STRIPE_SECRET_KEY=""
STRIPE_WEBHOOK_SECRET=""
"@ | Out-File -FilePath ".env" -Encoding UTF8
    Write-Host "✓ .env file created" -ForegroundColor Green
    Write-Host ""
    Write-Host "⚠ IMPORTANT: You need to update DATABASE_URL in .env file" -ForegroundColor Yellow
    Write-Host "Get a free database from: https://supabase.com" -ForegroundColor Yellow
    Write-Host ""
    $continue = Read-Host "Have you updated the DATABASE_URL? (y/n)"
    if ($continue -ne "y") {
        Write-Host "Please update .env file and run this script again" -ForegroundColor Yellow
        pause
        exit 0
    }
}

# Step 4: Set up database
Write-Host "[4/5] Setting up database tables..." -ForegroundColor Yellow
& $nodePath run db:push
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Database setup failed!" -ForegroundColor Red
    Write-Host "Check your DATABASE_URL in .env file" -ForegroundColor Yellow
    pause
    exit 1
}
Write-Host "✓ Database tables created" -ForegroundColor Green
Write-Host ""

# Step 5: Seed database
Write-Host "[5/5] Adding sample data..." -ForegroundColor Yellow
& $nodePath run db:seed
Write-Host "✓ Sample data added" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✓ SETUP COMPLETE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Starting the website..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Website URL: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Default admin login:" -ForegroundColor Yellow
Write-Host "  Email: admin@saiaqua.com" -ForegroundColor White
Write-Host "  Password: admin123" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

# Start the dev server
& $nodePath run dev

