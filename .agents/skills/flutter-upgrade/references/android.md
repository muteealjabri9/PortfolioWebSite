# Android

## Versions for Flutter 3.50
| Tool | Minimum | Template default |
|---|---|---|
| Android Gradle Plugin (below 10) | 9.1.1 | 9.3.1 |
| Gradle | 9.3.1 | 9.5.0 |
| Kotlin Gradle Plugin (if applied) | 2.4.10 | 2.4.20 |
| Java | 17 | 17 |

Prefer the values in the reference project. Source: https://docs.flutter.dev/release/breaking-changes/android-build-tool-minimum-versions

## Files
- `android/settings.gradle(.kts)`: AGP and Kotlin plugin versions. Also check `gradle/libs.versions.toml`.
- `android/gradle/wrapper/gradle-wrapper.properties`: `distributionUrl` (update `distributionSha256Sum` too if present).
- `android/app/build.gradle(.kts)`: Java/JVM target, `compileSdk`, `targetSdk`, `minSdk`, `ndkVersion`. Keep `flutter.*` references; don't replace them with numbers. Don't lower a `minSdk` the project raised on purpose.
- `android/gradle.properties`: see below.

Wrong Java version: `flutter config --jdk-dir=<path to JDK 17+>` (ask first; it is a machine-wide setting).

If the project still uses `apply from: ".../flutter.gradle"`, move to the declarative `plugins {}` blocks shown in the reference project.

## Built-in Kotlin (AGP 9)
Keep these in `gradle.properties` until the app **and every plugin** support built-in Kotlin:

    android.builtInKotlin=false
    android.newDsl=false

To migrate the app, only if it applies Kotlin and all plugins are ready:
1. Remove `id("kotlin-android")` or `apply plugin: 'kotlin-android'` from `app/build.gradle(.kts)`.
2. Replace `android { kotlinOptions { jvmTarget = ... } }` with a top-level block:

       kotlin {
           compilerOptions {
               jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
           }
       }

3. Set `android.builtInKotlin=true` and build.

If the build fails because of a plugin, restore `false` and report the plugin.
Guide: https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin/for-app-developers
