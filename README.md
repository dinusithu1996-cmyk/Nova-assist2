# Nova — In-Car Voice AI Assistant (2024 Daihatsu Rocky 1000cc Turbo)

## Included Files
1. `app/src/main/AndroidManifest.xml`
2. `app/src/main/res/layout/activity_main.xml`
3. `app/src/main/java/com/example/nova/NovaWakeService.kt`
4. `app/src/main/java/com/example/nova/MainActivity.kt`
5. `app/src/main/assets/assistant.html`
6. `settings.gradle.kts`, `build.gradle.kts`, `app/build.gradle.kts`
7. `.github/workflows/build-nova-apk.yml`

## Quick Start (Android Studio)
1. Create a new **Empty Views Activity** project in Android Studio (Kotlin, package `com.example.nova`).
2. Copy the 5 files inside `app/src/main/` into your project's matching paths.
3. Click **Build -> Build Bundle(s) / APK(s) -> Build APK(s)**.
4. Install `app/build/outputs/apk/debug/app-debug.apk` on your car Android player.
5. Open **Nova**, allow Microphone & Notification permissions, and enter your Gemini API Key via the **API Key** button.
