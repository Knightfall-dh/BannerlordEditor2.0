# Bannerlord Banner Editor 2.0 - Setup Guide

This guide will help you convert your existing banner editor from a Python-based web server to a standalone Electron executable.

## What We've Created

✅ **Electron Application Structure**
- `main.js` - Main Electron process that handles the application window and server
- `package.json` - Project configuration with build settings
- `README.md` - Comprehensive documentation
- `build.bat` - Automated build script
- `dev.bat` - Development testing script
- `Launch Banner Editor.bat` - User-friendly launcher
- `.gitignore` - Excludes build artifacts

## Quick Start

### For Immediate Use (Development Mode)

1. **Double-click** `Launch Banner Editor.bat` to run the application
2. The app will automatically install dependencies and start

### For Building the Executable

1. **Double-click** `build.bat` to create the installer
2. The installer will be created in the `dist` folder
3. Run the installer to install the application

## Detailed Setup Steps

### Prerequisites

1. **Install Node.js** (version 16 or higher)
   - Download from: https://nodejs.org/
   - Choose the LTS version
   - Make sure to check "Add to PATH" during installation

2. **Verify Installation**
   ```bash
   node --version
   npm --version
   ```

### Step 1: Install Dependencies

```bash
npm install
```

This installs:
- Electron (desktop application framework)
- electron-builder (creates installers)

### Step 2: Test the Application

```bash
npm start
```

Or double-click `dev.bat`

### Step 3: Build the Executable

```bash
npm run dist
```

Or double-click `build.bat`

The installer will be created as:
`dist/Bannerlord Banner Editor Setup.exe`

## How It Works

### Before (Python Method)
1. Run `.bat` file
2. Python starts HTTP server on port 8000
3. Browser opens to `localhost:8000`
4. User interacts with web interface

### After (Electron Method)
1. Double-click executable or launcher
2. Electron creates native application window
3. Built-in HTTP server serves files
4. User interacts with native app interface

## Benefits of Electron Version

✅ **No Python Required** - Users don't need Python installed
✅ **Single Executable** - Easy distribution and installation
✅ **Native Application** - Proper menus, window controls, shortcuts
✅ **Professional Look** - Looks like a real desktop application
✅ **Easy Updates** - Can be updated like any Windows application
✅ **Better UX** - No command prompt windows or browser tabs

## File Structure

```
BannerlordEditor2.0/
├── main.js                    # Electron main process
├── package.json               # Project configuration
├── index.html                 # Main banner editor interface
├── appac9b.js                 # Application logic
├── appac9b.css                # Styling
├── static/                    # Banner assets
├── build.bat                  # Build script
├── dev.bat                    # Development script
├── Launch Banner Editor.bat   # User launcher
├── README.md                  # Documentation
├── SETUP_GUIDE.md            # This guide
└── .gitignore                # Git ignore rules
```

## Customization Options

### Change Application Icon
1. Replace `favicon.ico` with your custom icon
2. Update `package.json` build.icon path if needed

### Modify Window Size
Edit `main.js`:
```javascript
mainWindow = new BrowserWindow({
  width: 1400,    // Change width
  height: 900,    // Change height
  minWidth: 1200, // Minimum width
  minHeight: 800  // Minimum height
});
```

### Add Custom Menus
Edit the `createMenu()` function in `main.js`

### Change Installer Settings
Modify the `build` section in `package.json`

## Troubleshooting

### Common Issues

**"Node.js is not installed"**
- Download and install Node.js from https://nodejs.org/
- Make sure to check "Add to PATH" during installation

**"npm install fails"**
- Check your internet connection
- Try running as administrator
- Clear npm cache: `npm cache clean --force`

**"Build fails"**
- Make sure all files are present
- Check that Node.js version is 16 or higher
- Try deleting `node_modules` and running `npm install` again

**"App won't start"**
- Check console for error messages
- Make sure port 8000 is not in use
- Try running `npm start` from command line

### Getting Help

1. Check the console output for error messages
2. Verify all files are present in the project directory
3. Ensure Node.js is properly installed
4. Try running commands manually to isolate issues

## Distribution

### For Users
1. Build the executable using `build.bat`
2. Share the installer from the `dist` folder
3. Users can install and run without any technical knowledge

### For Developers
1. Share the entire project folder
2. Include the `Launch Banner Editor.bat` for easy testing
3. Provide the `README.md` for setup instructions

## Next Steps

1. **Test thoroughly** - Make sure all banner editor features work
2. **Customize branding** - Add your own icon and application name
3. **Create installer** - Build the final executable
4. **Distribute** - Share with the Bannerlord community

## Support

If you encounter issues:
1. Check this setup guide
2. Review the README.md file
3. Check console output for error messages
4. Verify all prerequisites are installed

The Electron version provides a much better user experience and makes your banner editor accessible to users who don't have Python or technical knowledge! 