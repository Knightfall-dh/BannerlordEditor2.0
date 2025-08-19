# Bannerlord Banner Editor 2.0 - Electron Edition

A desktop application for creating and customizing banners for Mount & Blade II: Bannerlord.

## Features

- **Desktop Application**: No need for Python or command line - just double-click to run
- **Full Banner Editor**: All the features of the web version in a native app
- **Easy Installation**: Simple installer for Windows
- **Professional UI**: Native application menus and controls

## Installation

### For Users (Download Executable)

1. Download the latest release from the releases page
2. Run the installer (`Bannerlord Banner Editor Setup.exe`)
3. Follow the installation wizard
4. Launch from Start Menu or Desktop shortcut

### For Developers (Build from Source)

#### Prerequisites

- Node.js (version 16 or higher)
- npm (comes with Node.js)

#### Build Steps

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Test the application:**
   ```bash
   npm start
   ```

3. **Build the executable:**
   ```bash
   npm run dist
   ```

4. **Find the installer:**
   The installer will be created in the `dist` folder as `Bannerlord Banner Editor Setup.exe`

## Usage

1. Launch the Bannerlord Banner Editor
2. Create your banner using the intuitive interface
3. Copy the banner code using the "Copy code" button
4. In Bannerlord, press `B` on the campaign map or click the banner in the Clan screen
5. Paste the code (Ctrl+V) to apply your banner

## Requirements

- **Bannerlord Mod**: You need the [Banner Color Persistence](https://www.nexusmods.com/mountandblade2bannerlord/mods/2637) mod by quakunk
- **Windows**: Currently supports Windows 10/11 (64-bit)

## How It Works

The Electron app packages the web-based banner editor into a standalone desktop application. It includes:

- A built-in HTTP server to serve the banner editor files
- Native application window with proper menus
- Automatic file serving for all banner assets
- Professional installer and shortcuts

## Development

### Project Structure

- `main.js` - Main Electron process
- `package.json` - Project configuration and build settings
- `index.html` - Main banner editor interface
- `static/` - Banner assets and images
- `appac9b.js` - Main application logic
- `appac9b.css` - Styling

### Building

```bash
# Development
npm start

# Build for distribution
npm run dist

# Build without installer (for testing)
npm run pack
```

### Customization

You can modify the build configuration in `package.json` under the `build` section:

- Change the app icon
- Modify installer settings
- Add additional file types
- Configure window properties

## Troubleshooting

### Common Issues

1. **App won't start**: Make sure you have the latest version of Node.js installed
2. **Missing assets**: Ensure all files are present in the project directory
3. **Build fails**: Check that all dependencies are installed with `npm install`

### Support

For issues with the banner editor itself, refer to the original web version documentation.

## License

This project is licensed under the MIT License.

## Credits

- Original banner editor by the Bannerlord community (BizzFarts aka gooboon)
- Historical Banner Icons by NenadPiconi
- Electron packaging and desktop integration
- Banner assets from Mount & Blade II: Bannerlord 