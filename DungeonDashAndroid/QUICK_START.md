# Dungeon Dash Android - Quick Start

Turn your Dungeon Dash HTML file into a native Android app in minutes!

## ⚡ Fastest Way (Using Android Studio)

### Step 1: Install Android Studio
Download from: https://developer.android.com/studio

### Step 2: Open the Project
1. Open Android Studio
2. Click "Open an existing project"
3. Select the `DungeonDashAndroid` folder
4. Wait for the Gradle sync to finish (may take a few minutes)

### Step 3: Build the APK
1. In Android Studio, go to **Build** → **Build Bundle(s) / APK(s)** → **Build APK(s)**
2. Wait for the build to complete
3. Click the notification to locate your APK

The APK will be at: `app/build/outputs/apk/debug/app-debug.apk`

### Step 4: Install on Your Device
**Option A - USB:**
1. Enable USB debugging on your Android device (Settings → Developer Options)
2. Connect your device to your computer
3. In Android Studio, click the "Run" button (▶️) and select your device

**Option B - Manual:**
1. Copy the APK file to your Android device
2. On your device, enable "Install from Unknown Sources" in Settings
3. Open the APK file to install

---

## 🖥️ Using Command Line (Windows)

### Prerequisites
1. Install [Java JDK 17](https://adoptium.net/)
2. Install [Android SDK](https://developer.android.com/studio#command-line-tools-only) (or just install Android Studio which includes the SDK)

### Build
```cmd
cd DungeonDashAndroid
build.bat
```

The script will:
- Check for Java
- Download Gradle wrapper if needed
- Build the debug APK
- Show you where to find it

### Install
Connect your Android device with USB debugging enabled, then:
```cmd
install.bat
```

Or manually:
```cmd
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

---

## 📝 What Gets Packaged?

The following files from your Dungeon-Dash-main folder are bundled:
- `index.html` → Main app (copied to `assets/`)
- `5E_CharacterSheet_Fillable (1).pdf` → Character sheet (copied to `assets/`)

All CSS and JavaScript is embedded in the HTML file, so the app works completely offline!

---

## 🔄 Updating the App

To update your app with new HTML content:

1. Replace `DungeonDashAndroid/app/src/main/assets/index.html` with your updated file
2. Rebuild the APK using the steps above
3. Install the new APK (it will replace the old one)

---

## 🛠️ Troubleshooting

| Problem | Solution |
|---------|----------|
| Build fails with "SDK not found" | Set ANDROID_HOME environment variable or open in Android Studio |
| "Gradle wrapper not found" | Run `build.bat` which will download it, or open in Android Studio |
| App shows blank white screen | Check that `index.html` is in the `assets` folder |
| Can't upload files | Grant storage permission when prompted; on Android 11+, allow "All Files Access" in Settings |
| Installation blocked | Enable "Install from Unknown Sources" in Android Settings |

---

## 📱 App Features

- ✅ **Fully Offline** - No internet required after installation
- ✅ **Local Storage** - Your data persists between sessions
- ✅ **File Upload Support** - Load maps, schedules, and character sheets
- ✅ **PDF Viewer** - View character sheets within the app
- ✅ **Fullscreen Mode** - Immersive gaming experience
- ✅ **Back Button Handling** - Proper navigation within the app

---

## 📦 Creating a Release Version

For distributing your app:

1. In Android Studio: **Build** → **Generate Signed Bundle / APK**
2. Create a keystore (save it somewhere safe!)
3. Select "Release" build type
4. The signed APK will be in `app/release/`

**Important**: Keep your keystore file safe - you'll need it to update the app later!

---

## 🎨 Customization

### Change App Name
Edit `app/src/main/res/values/strings.xml`

### Change Icon
Replace the icon files in `app/src/main/res/mipmap-*/` folders (multiple sizes needed)

### Change Package Name
Edit `app/build.gradle` and change `applicationId`

---

## ❓ Need Help?

Check the full [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md) for detailed information.

Common resources:
- Android Studio: https://developer.android.com/studio
- Android Developer Docs: https://developer.android.com/docs
- Gradle: https://gradle.org/
