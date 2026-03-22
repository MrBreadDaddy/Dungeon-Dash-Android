# ProGuard rules for Dungeon Dash

# Keep the MainActivity
-keep class com.dungeondash.app.MainActivity { *; }

# Keep WebView JavaScript interface
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Keep annotations
-keepattributes *Annotation*
