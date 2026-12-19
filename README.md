# Skyline Lobbers

Original rooftop artillery duel for Android (landscape). Game logic is HTML5 canvas in `app/assets/index.html`, wrapped in a WebView (`MainActivity.java`).

Build: `./build.sh` (needs `android-sdk-platform-23 aapt zipalign apksigner dalvik-exchange` + JDK). A debug keystore is generated into `keystore/` on first build (not committed).
