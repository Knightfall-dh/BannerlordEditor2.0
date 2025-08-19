const fs = require('fs');
const path = require('path');

// Read the JavaScript file
const jsPath = path.join(__dirname, 'appac9b.js');
let content = fs.readFileSync(jsPath, 'utf8');

console.log('Fixing static paths in appac9b.js...');

// Replace the hardcoded /static path with a relative path
// This will make it work with direct file loading
content = content.replace(
    'var n = "".concat("/static");',
    'var n = "".concat("./static");'
);

// Write the modified content back
fs.writeFileSync(jsPath, content, 'utf8');

console.log('✅ Static paths fixed!');
console.log('The app should now work with direct file loading.'); 