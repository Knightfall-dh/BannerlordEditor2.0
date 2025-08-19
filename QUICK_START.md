# Quick Start Guide - Bannerlord Banner Editor 2.0

## 🎯 **You're Right - No Python Needed!**

Electron.js comes with its own built-in Chromium browser, so **no Python is required at all**.

## 🚀 **Quick Start Options**

### Option 1: Simple Mode (Recommended)
**Best for: Quick testing and development**

1. **Double-click** `simple-start.bat`
2. Electron installs automatically
3. App opens in native window
4. **No build tools needed**

### Option 2: Development Mode
**Best for: Full development with build tools**

1. **Double-click** `Launch Banner Editor.bat`
2. Uses full configuration
3. Includes installer creation tools

### Option 3: Manual Start
**Best for: Developers**

```bash
npm install electron@latest --save-dev
npx electron .
```

## 📁 **File Overview**

### Simple Version (Use This First)
- `main-simple.js` - Loads HTML directly (no HTTP server)
- `package-simple.json` - Minimal configuration
- `simple-start.bat` - Easy launcher

### Full Version (Advanced)
- `main.js` - Includes HTTP server (optional)
- `package.json` - Full build configuration
- `build.bat` - Creates installer

## 🔧 **How It Works**

### Before (Python Method)
```
.bat file → Python server → Browser → localhost:8000
```

### After (Electron Method)
```
Executable → Electron window → Chromium → index.html
```

## ✅ **Benefits**

- **No Python required** - Everything in Electron
- **No browser needed** - Chromium built-in
- **No HTTP server** - Direct file loading
- **Native app** - Professional look
- **Single executable** - Easy distribution

## 🛠 **Troubleshooting**

### If Electron Won't Install
1. Try `simple-start.bat` (minimal dependencies)
2. Check Node.js installation
3. Run as administrator

### If App Won't Start
1. Check console for errors
2. Verify all files present
3. Try simple version first

## 📖 **Documentation**

- `ELECTRON_EXPLANATION.md` - Technical details
- `SETUP_GUIDE.md` - Full setup guide
- `README.md` - User documentation

## 🎮 **Next Steps**

1. **Test the app** - Double-click `simple-start.bat`
2. **Customize** - Modify `main-simple.js` for changes
3. **Build installer** - Use `build.bat` when ready
4. **Share** - Distribute the installer

---

**The Electron version is simpler, faster, and more user-friendly than the Python approach!** 