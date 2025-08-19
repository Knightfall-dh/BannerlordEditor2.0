# Troubleshooting Guide - Bannerlord Banner Editor

## 🚨 **Black Screen Issue**

If you're getting a black screen after installing the executable, this is likely due to file path issues in the packaged version.

## ✅ **Solutions**

### Solution 1: Try the Direct Loading Version
The direct loading version bypasses the HTTP server and loads files directly:

1. **Double-click** `build-direct.bat`
2. This creates a version that loads files directly without HTTP server
3. Install the new version and test

### Solution 2: Check Console for Errors
To see what's going wrong:

1. **Right-click** the app icon
2. **Select** "Open file location"
3. **Right-click** "Bannerlord Banner Editor.exe"
4. **Select** "Run as administrator"
5. **Check** for error messages in the console

### Solution 3: Manual Debugging
If you want to debug the issue:

1. **Open Command Prompt** as administrator
2. **Navigate** to the app directory:
   ```cmd
   cd "C:\Program Files\Bannerlord Banner Editor"
   ```
3. **Run** the executable directly:
   ```cmd
   "Bannerlord Banner Editor.exe"
   ```
4. **Look** for error messages

## 🔧 **Common Issues**

### Issue 1: HTTP Server Not Starting
**Symptoms**: Black screen, no content
**Cause**: Port 8000 in use or server failed to start
**Solution**: Use the direct loading version (`build-direct.bat`)

### Issue 2: File Path Issues
**Symptoms**: 404 errors in console
**Cause**: Files not found in packaged version
**Solution**: The direct loading version fixes this

### Issue 3: Permission Issues
**Symptoms**: App won't start or crashes
**Cause**: Windows security blocking the app
**Solution**: 
1. Run as administrator
2. Add exception in Windows Defender
3. Check Windows SmartScreen settings

### Issue 4: Missing Dependencies
**Symptoms**: App crashes on startup
**Cause**: Missing system libraries
**Solution**: Install Visual C++ Redistributable

## 🧪 **Testing Steps**

### Step 1: Test Development Version
```bash
# Test the working development version
double-click server-start.bat
```

### Step 2: Test Direct Loading Version
```bash
# Build and test direct loading version
double-click build-direct.bat
```

### Step 3: Compare Results
- Development version works ✅
- Server version (black screen) ❌
- Direct version (should work) ✅

## 📁 **File Structure Check**

Make sure these files are included in the build:
```
app/
├── main-server.js (or main-direct.js)
├── index.html
├── appac9b.js
├── appac9b.css
├── static/
│   ├── img/
│   ├── t/
│   └── ...
└── ...
```

## 🔍 **Debugging Commands**

### Check if files are packaged correctly:
1. **Extract** the installer
2. **Navigate** to `resources/app/`
3. **Verify** all files are present

### Check console output:
1. **Run** the app from command line
2. **Look** for error messages
3. **Note** any file path issues

## 🎯 **Recommended Approach**

1. **Use the direct loading version** (`build-direct.bat`)
2. **Test thoroughly** before distribution
3. **Include troubleshooting instructions** for users
4. **Provide fallback** to development version if needed

## 📝 **User Instructions**

If users encounter the black screen:

1. **Try running as administrator**
2. **Check Windows Defender** for blocked apps
3. **Contact support** with error messages
4. **Use development version** as fallback

## 🎉 **Success Indicators**

The app is working correctly when:
- ✅ Window opens with banner editor interface
- ✅ Images load properly
- ✅ All controls are functional
- ✅ No console errors
- ✅ App responds to user input

**The direct loading version should resolve the black screen issue!** 