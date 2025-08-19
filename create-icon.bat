@echo off
echo Icon Creation Guide for Bannerlord Banner Editor
echo.

echo The build failed because favicon.ico needs to be at least 256x256 pixels.
echo.

echo To fix this, you have two options:
echo.

echo OPTION 1: Remove icon (current fix)
echo - The build will work without an icon
echo - App will use default Windows icon
echo.

echo OPTION 2: Create proper icon
echo - Create a 256x256 or larger .ico file
echo - Replace favicon.ico with your new icon
echo - Uncomment the icon line in package-build.json
echo.

echo To create a proper icon:
echo 1. Use an image editor (Photoshop, GIMP, etc.)
echo 2. Create a 256x256 pixel image
echo 3. Save as .ico format
echo 4. Replace favicon.ico with your new file
echo 5. Uncomment "icon": "favicon.ico" in package-build.json
echo.

echo For now, the build will work without an icon.
echo.

pause 