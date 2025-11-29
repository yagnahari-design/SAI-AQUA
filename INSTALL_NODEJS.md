# How to Install Node.js (Required First Step)

## Why You Need Node.js

Node.js is required to run the website. It's free and easy to install.

## Installation Steps

### Method 1: Direct Download (Recommended)

1. **Go to the official website:**
   - Open your browser
   - Visit: **https://nodejs.org/**
   - You'll see two download buttons

2. **Download the LTS version:**
   - Click the green "LTS" button (Long Term Support)
   - This is the stable, recommended version
   - The file will be something like: `node-v20.x.x-x64.msi`

3. **Run the installer:**
   - Double-click the downloaded file
   - Click "Next" through the installation wizard
   - **IMPORTANT:** Make sure "Add to PATH" is checked (it should be by default)
   - Click "Install"
   - Wait for installation to complete

4. **Restart your computer:**
   - This is important so Windows recognizes Node.js
   - Save any work and restart

5. **Verify installation:**
   - After restart, open a new Command Prompt or PowerShell
   - Type: `node --version`
   - You should see something like: `v20.11.0`
   - Type: `npm --version`
   - You should see something like: `10.2.4`

### Method 2: Using Winget (Windows Package Manager)

If you have Windows 10/11 with winget:

1. Open PowerShell as Administrator
2. Run: `winget install OpenJS.NodeJS.LTS`
3. Restart your computer

### Method 3: Using Chocolatey

If you have Chocolatey installed:

1. Open PowerShell as Administrator
2. Run: `choco install nodejs-lts`
3. Restart your computer

## After Installation

Once Node.js is installed, come back to this folder and:

1. **Double-click `setup.bat`** - This will automatically set up everything
   
   OR

2. **Follow the QUICK_START.md guide** for manual setup

## Troubleshooting

### "node is not recognized"
- Make sure you restarted your computer after installation
- Try opening a NEW terminal window
- Check if Node.js is in PATH: Open System Properties → Environment Variables

### Installation fails
- Make sure you have administrator rights
- Try downloading the installer again
- Check Windows Defender isn't blocking it

## Next Steps

After Node.js is installed:
1. Run `setup.bat` in this folder
2. Or follow `QUICK_START.md`

