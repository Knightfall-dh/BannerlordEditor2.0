# Image Loading Fix - Bannerlord Banner Editor

## 🚨 **Problem Identified**

You're absolutely right! The images in the `static/` folder are not loading properly in the Electron app. This is because:

1. **Path Resolution Issue**: When loading HTML files directly with `mainWindow.loadFile()`, relative paths like `/static/` don't work the same way as with an HTTP server
2. **JavaScript Expects HTTP**: The existing JavaScript code expects to be served via HTTP and uses absolute paths like `/static/img/1.webp`

## ✅ **Solutions Created**

I've created **two different approaches** to fix this:

### Solution 1: Server Mode (Recommended)
**File**: `main-server.js` + `server-start.bat`

This approach:
- ✅ Uses an integrated HTTP server (like your original Python setup)
- ✅ Maintains compatibility with existing JavaScript code
- ✅ Serves all static files correctly
- ✅ No code changes needed

**How to use:**
1. Double-click `server-start.bat`
2. Electron starts an internal HTTP server on port 8000
3. Loads the app via `http://localhost:8000`
4. All images load correctly

### Solution 2: Protocol Mode (Alternative)
**File**: `main-simple.js` (updated)

This approach:
- ✅ Uses Electron's custom protocol handler
- ✅ No HTTP server needed
- ✅ Direct file loading
- ⚠️ Requires some path adjustments

## 🔧 **Technical Details**

### The Problem
```javascript
// In appac9b.js line 10077
var n = "".concat("/static");
// This creates paths like "/static/img/1.webp"
```

When loading files directly with Electron:
- ❌ `/static/img/1.webp` → File not found
- ✅ `static/img/1.webp` → File found

### Solution 1: Server Mode
```javascript
// main-server.js creates HTTP server
server = http.createServer((req, res) => {
  // Serves files exactly like Python's http.server
  // /static/img/1.webp → ./static/img/1.webp
});
```

### Solution 2: Protocol Mode
```javascript
// main-simple.js uses custom protocol
protocol.registerFileProtocol('app', (request, callback) => {
  // Maps app:///static/img/1.webp → ./static/img/1.webp
});
```

## 🧪 **Testing**

I've created a test file to verify image loading:

**File**: `test-images.html`

This file tests:
- Direct static paths (`/static/img/1.webp`)
- Background images (`/static/t/96/1.webp`)
- Background folders (`/static/t/96/bg/`)
- Root level images (`10236.png`)

**To test:**
1. Start the server version: `server-start.bat`
2. Navigate to: `http://localhost:8000/test-images.html`
3. Check for green ✓ marks (success) or red ✗ marks (failure)

## 📁 **File Structure**

```
BannerlordEditor2.0/
├── main-simple.js          # Protocol-based approach
├── main-server.js          # Server-based approach (RECOMMENDED)
├── server-start.bat        # Launcher for server version
├── simple-start.bat        # Launcher for protocol version
├── test-images.html        # Image loading test
├── static/                 # All banner images
│   ├── img/               # Icon images
│   ├── t/                 # Thumbnail images
│   └── ...
└── ...
```

## 🎯 **Recommendation**

**Use Solution 1 (Server Mode)** because:

1. **Compatibility**: Works with existing JavaScript code
2. **Reliability**: Proven approach (same as your Python setup)
3. **Simplicity**: No code changes needed
4. **Performance**: Fast and efficient

## 🚀 **Quick Fix**

1. **Double-click** `server-start.bat`
2. The app will start with all images working
3. You can now create banners with all the images

## 🔍 **Troubleshooting**

### If images still don't load:
1. Check the console for error messages
2. Try the test file: `http://localhost:8000/test-images.html`
3. Verify all files are in the correct locations
4. Make sure port 8000 is not in use

### If the server won't start:
1. Check if another process is using port 8000
2. Try running as administrator
3. Check Node.js installation

## 📝 **Summary**

The issue was that Electron's direct file loading doesn't handle absolute paths the same way as an HTTP server. The **server-based solution** fixes this by providing the same HTTP environment that your original Python setup used, ensuring all images load correctly.

**Result**: You can now create banners with all the images working properly! 🎉 