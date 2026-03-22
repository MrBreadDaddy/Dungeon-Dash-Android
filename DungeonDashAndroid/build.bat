@echo off
echo ==========================================
echo Dungeon Dash Android Build Script
echo ==========================================
echo.

REM Check if Java is installed
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java JDK 17 from: https://adoptium.net/
    pause
    exit /b 1
)

echo Java version:
java -version 2>&1 | find "version"
echo.

REM Check if gradle wrapper jar exists
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo Downloading Gradle Wrapper...
    call :download_wrapper
    if errorlevel 1 (
        echo ERROR: Failed to download gradle wrapper
        pause
        exit /b 1
    )
)

echo.
echo Cleaning previous build...
call gradlew.bat clean
if errorlevel 1 (
    echo WARNING: Clean failed, continuing anyway...
)

echo.
echo Building Debug APK...
call gradlew.bat assembleDebug

if errorlevel 1 (
    echo.
    echo ==========================================
    echo BUILD FAILED
    echo ==========================================
    echo Check the error messages above
    pause
    exit /b 1
)

echo.
echo ==========================================
echo BUILD SUCCESSFUL!
echo ==========================================
echo.
echo APK Location:
dir /b "app\build\outputs\apk\debug\app-debug.apk" 2>nul
if errorlevel 1 (
    dir /s /b "app\build\outputs\apk\*\*.apk" 2>nul
)
echo.
echo To install on your device:
echo   1. Enable USB debugging on your Android device
echo   2. Connect your device via USB
echo   3. Run: adb install -r app\build\outputs\apk\debug\app-debug.apk
echo.
echo Or manually copy the APK to your device and install it.
echo.
pause
exit /b 0

:download_wrapper
    echo Creating gradle wrapper...
    
    REM Try to download using PowerShell
    powershell -Command "& {Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/v8.5.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'}" 2>nul
    
    if exist "gradle\wrapper\gradle-wrapper.jar" (
        echo Gradle wrapper downloaded successfully
        exit /b 0
    )
    
    echo WARNING: Could not download gradle-wrapper.jar automatically
    echo.
    echo Please download it manually:
    echo   1. Go to: https://github.com/gradle/gradle/blob/v8.5.0/gradle/wrapper/gradle-wrapper.jar
    echo   2. Click "Download" or "Raw"
    echo   3. Save to: %CD%\gradle\wrapper\gradle-wrapper.jar
    echo.
    echo Or use Android Studio to open this project and build from there.
    echo.
    exit /b 1
