const fs = require('fs');
const path = require('path');

// Read the JavaScript file
const jsPath = path.join(__dirname, 'appac9b.js');
let content = fs.readFileSync(jsPath, 'utf8');

console.log('Restoring original static paths in appac9b.js...');

// Restore the original /static path
content = content.replace(
    'var n = "".concat("./static");',
    'var n = "".concat("/static");'
);

// Write the modified content back
fs.writeFileSync(jsPath, content, 'utf8');

console.log('✅ Original static paths restored!');
console.log('The app will now work with HTTP server again.'); 