# Releasing Dungeon Dash Android APK

## Creating a GitHub Release

### Method 1: Web Interface (Easiest)

1. Go to your GitHub repository: `https://github.com/YOUR_USERNAME/Dungeon-Dash`
2. Click on **"Releases"** in the right sidebar
3. Click the **"Create a new release"** button
4. Fill in the release details:
   - **Tag version**: `v1.0.0`
   - **Release title**: `Dungeon Dash v1.0.0`
   - **Description**: 
     ```
     # Dungeon Dash Android App
     
     Native Android APK that runs the Dungeon Dash HTML app offline.
     
     ## Installation
     1. Download `DungeonDash.apk` below
     2. Enable "Install from Unknown Sources" on your Android device
     3. Open the APK to install
     
     ## Features
     - Fully offline - no server needed
     - Local storage for your data
     - File upload support
     - PDF viewer for character sheets
     
     ## Requirements
     - Android 7.0+ (API 24)
     ```
5. Drag and drop the APK file into the "Attach binaries" area
6. Click **"Publish release"**

### Method 2: GitHub CLI

Install the GitHub CLI first: https://cli.github.com/

Then run:
```bash
gh release create v1.0.0 DungeonDash.apk \
  --title "Dungeon Dash v1.0.0" \
  --notes-file release-notes.md
```

### Method 3: Git Command Line

```bash
# Create a tag
git tag -a v1.0.0 -m "Dungeon Dash v1.0.0 release"

# Push the tag
git push origin v1.0.0

# Then create release via GitHub web interface or API
```

## Where to Find the APK

After building, the APK is located at:
```
DungeonDashAndroid/app/build/outputs/apk/debug/app-debug.apk
```

Or after running my build script:
```
C:\Temp\DungeonDash.apk
```

## Versioning

Follow semantic versioning:
- **v1.0.0** - Major release
- **v1.1.0** - New features
- **v1.1.1** - Bug fixes

## Signing for Release

For production releases, you should sign your APK:

1. Generate a keystore:
```bash
keytool -genkey -v -keystore dungeondash.keystore -alias dungeondash -keyalg RSA -keysize 2048 -validity 10000
```

2. Sign the APK:
```bash
jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 -keystore dungeondash.keystore app-release-unsigned.apk dungeondash
```

3. Align the APK:
```bash
zipalign -v 4 app-release-unsigned.apk DungeonDash-release.apk
```

## Important Notes

⚠️ **Keep your keystore safe!** You need it to update the app on Google Play or F-Droid.

⚠️ **Don't commit APKs to git!** Use GitHub Releases instead to avoid bloating your repository.

## Troubleshooting

**APK too large for GitHub?**
- GitHub has a 100MB file limit for releases
- If your APK exceeds this, you may need to use Git LFS or an external hosting service

**Users can't install?**
- Make sure they're enabling "Install from Unknown Sources"
- Some Android versions require allowing the specific app (browser/file manager) to install APKs
