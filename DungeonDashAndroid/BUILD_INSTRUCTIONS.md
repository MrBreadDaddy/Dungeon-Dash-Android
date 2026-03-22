# Dungeon Dash Android App

This is an Android WebView wrapper that packages the Dungeon Dash HTML app as a native Android application. The app runs completely offline without needing a server.

## Features

- **Fully Offline**: All HTML, CSS, JavaScript, and assets are bundled in the APK
- **Native Feel**: Full-screen immersive experience with native navigation
- **File Access**: Supports loading local files and PDFs
- **Local Storage**: WebView localStorage persists between sessions
- **Permissions**: Handles storage permissions for file uploads

## Prerequisites

### Option 1: Android Studio (Recommended)
1. Download and install [Android Studio](https://developer.android.com/studio)
2. Install the Android SDK (API 24-34)

### Option 2: Command Line Build
1. Install [Java JDK 17](https://adoptium.net/)
2. Install [Android SDK Command Line Tools](https://developer.android.com/studio#command-line-tools-only)
3. Set environment variables:
   ```cmd
   set ANDROID_HOME=C:\Users\%USERNAME%\AppData\Local\Android\Sdk
   set PATH=%PATH%;%ANDROID_HOME%\platform-tools;%ANDROID_HOME\cmdline-tools\latest\bin
   ```

## Building the APK

### Method 1: Using Android Studio (Easiest)

1. Open Android Studio
2. Select "Open an existing project"
3. Navigate to and select the `DungeonDashAndroid` folder
4. Wait for Gradle sync to complete
5. Go to **Build** → **Build Bundle(s) / APK(s)** → **Build APK(s)**
6. The APK will be created at: `app/build/outputs/apk/debug/app-debug.apk`

To create a release APK:
1. Go to **Build** → **Generate Signed Bundle / APK**
2. Select "APK"
3. Create or select a keystore for signing
4. Follow the prompts to generate the signed APK

### Method 2: Using Command Line (Windows)

1. Open Command Prompt or PowerShell in the `DungeonDashAndroid` folder

2. Run the build script:
   ```cmd
   build.bat
   ```
   
   Or manually:
   ```cmd
   gradlew.bat assembleDebug
   ```

3. The APK will be created at: `app/build/outputs/apk/debug/app-debug.apk`

### Method 3: Using PowerShell

```powershell
# Navigate to project directory
cd DungeonDashAndroid

# Run Gradle wrapper
.\gradlew.bat assembleDebug

# Find the output APK
Get-ChildItem -Path app\build\outputs\apk -Recurse -Filter "*.apk"
```

## Installing the APK

### On Your Device:

1. **Enable Developer Options**:
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times

2. **Enable USB Debugging**:
   - Go to Settings → Developer Options
   - Turn on "USB Debugging"

3. **Install via USB**:
   ```cmd
   adb install -r app/build/outputs/apk/debug/app-debug.apk
   ```

### Or Transfer Manually:

1. Copy the APK to your device
2. Enable "Install from Unknown Sources" in Settings
3. Open the APK file on your device to install

## Project Structure

```
DungeonDashAndroid/
├── app/
│   ├── src/
│   │   ├── main/
│   │   │   ├── android/              # Kotlin source code
│   │   │   │   └── com/dungeondash/app/
│   │   │   │       └── MainActivity.kt    # Main WebView activity
│   │   │   ├── assets/               # Web assets (HTML, JS, CSS)
│   │   │   │   ├── index.html        # Main Dungeon Dash app
│   │   │   │   └── character_sheet.pdf   # Character sheet PDF
│   │   │   ├── res/                  # Android resources
│   │   │   │   ├── layout/           # Layout files
│   │   │   │   ├── values/           # Strings, colors, themes
│   │   │   │   └── xml/              # Config files
│   │   │   └── AndroidManifest.xml   # App manifest
│   │   └── build.gradle              # App-level build config
│   └── build.gradle                  # Module build config
├── build.gradle                      # Project-level build config
├── settings.gradle                   # Project settings
├── gradle.properties                 # Gradle properties
├── gradlew.bat                       # Gradle wrapper (Windows)
└── BUILD_INSTRUCTIONS.md             # This file
```

## Customizing the App

### Changing the App Name:
Edit `app/src/main/res/values/strings.xml`:
```xml
<string name="app_name">Your App Name</string>
```

### Changing the Icon:
Replace the icon files in:
- `app/src/main/res/mipmap-hdpi/`
- `app/src/main/res/mipmap-mdpi/`
- `app/src/main/res/mipmap-xhdpi/`
- `app/src/main/res/mipmap-xxhdpi/`
- `app/src/main/res/mipmap-xxxhdpi/`

### Updating the HTML Content:
Simply replace `app/src/main/assets/index.html` with your updated file and rebuild.

## Troubleshooting

### Build Errors

**"SDK not found"**:
- Make sure `ANDROID_HOME` environment variable is set correctly
- In Android Studio, go to File → Settings → Appearance & Behavior → System Settings → Android SDK

**"Gradle sync failed"**:
- Go to File → Sync Project with Gradle Files
- Or run: `gradlew.bat --refresh-dependencies`

**"Could not find gradle-wrapper.jar"**:
- Download from: https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar
- Place in `gradle/wrapper/` folder

### Runtime Issues

**App shows blank screen**:
- Check that `index.html` is in the `assets` folder
- Check logcat for JavaScript errors

**File upload doesn't work**:
- Grant storage permissions when prompted
- On Android 11+, you may need to grant "All Files Access" in Settings

**Local storage not persisting**:
- WebView localStorage should persist automatically
- Data is cleared if app data is cleared in Settings

## Generating a Signed Release APK

For distribution on app stores or sideloading:

1. In Android Studio: Build → Generate Signed Bundle / APK
2. Create a new keystore (or use existing)
   - Key store path: Choose a secure location
   - Password: Create a strong password
   - Key alias: "dungeondash"
   - Validity: 25+ years
3. Select "Release" build variant
4. The signed APK will be in: `app/release/`

**Important**: Keep your keystore file and passwords secure - you cannot update the app without them!

## Technical Details

- **Min SDK**: 24 (Android 7.0)
- **Target SDK**: 34 (Android 14)
- **Compile SDK**: 34
- **Kotlin**: 1.9.20
- **Gradle**: 8.5

## License

This is a wrapper application for the Dungeon Dash HTML app. Please respect the original app's license terms.
