# Dungeon Dash Android App

Native Android wrapper for the Dungeon Dash HTML application. Runs completely offline without needing a server.

## 📥 Download

**Latest Release**: [DungeonDash-v1.0.0.apk](DungeonDash-v1.0.0.apk)

## 📱 Installation

1. Download the APK file above on your Android device
2. Open the file
3. If prompted, enable "Install from Unknown Sources"
4. Tap "Install"

## ✨ Features

- **Fully Offline** - No internet connection required
- **Local Storage** - Your data persists between sessions
- **File Uploads** - Load maps, schedules, and character sheets
- **PDF Viewer** - View character sheets within the app
- **Fullscreen Mode** - Immersive gaming experience

## 🛠️ Building from Source

See [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) for detailed instructions.

Quick build:
```bash
./gradlew assembleDebug
```

## 📋 Requirements

- Android 7.0+ (API 24)
- ~10MB storage space

## 📝 License

Same license as the original Dungeon Dash project.

## 🔄 Updating

To update the HTML content:
1. Replace `app/src/main/assets/index.html` with your updated file
2. Rebuild the APK
3. Install the new version (it will replace the old one)
