@echo off
echo ==========================================
echo Dungeon Dash APK Installer
echo ==========================================
echo.

REM Check if ADB is available
adb version >nul 2>&1
if errorlevel 1 (
    echo ERROR: ADB (Android Debug Bridge) not found in PATH
    echo.
    echo Please install Android SDK Platform Tools:
    echo   https://developer.android.com/studio/releases/platform-tools
    echo.
    echo Or add ADB to your PATH:
    echo   set PATH=%%PATH%%;C:\Users\%USERNAME%\AppData\Local\Android\Sdk\platform-tools
    pause
    exit /b 1
)

echo ADB version:
adb version 2>&1 | find "version"
echo.

REM Check if device is connected
echo Checking for connected devices...
adb devices -l

echo.
set APK_PATH=app\build\outputs\apk\debug\app-debug.apk

if not exist "%APK_PATH%" (
    echo ERROR: APK not found at %APK_PATH%
    echo Please build the project first by running build.bat
    pause
    exit /b 1
)

echo Found APK: %APK_PATH%
echo.
echo Installing APK on connected device...
echo (Make sure USB debugging is enabled on your device)
echo.

adb install -r "%APK_PATH%"

if errorlevel 1 (
    echo.
    echo ==========================================
    echo INSTALLATION FAILED
    echo ==========================================
    echo.
    echo Common issues:
    echo   - Make sure USB debugging is enabled on your device
    echo   - Check that your device is properly connected
    echo   - Try: adb devices (to see connected devices)
    echo   - You may need to accept the USB debugging prompt on your device
    echo.
    pause
    exit /b 1
)

echo.
echo ==========================================
echo INSTALLATION SUCCESSFUL!
echo ==========================================
echo.
echo The Dungeon Dash app has been installed on your device.
echo You can now launch it from your app drawer.
echo.
pause
