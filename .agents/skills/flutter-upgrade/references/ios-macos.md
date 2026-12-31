# iOS and macOS

Builds need macOS with Xcode. On Windows or Linux, edit only what is clearly needed and report iOS/macOS as **not verified**.

## Swift Package Manager
- On by default since Flutter 3.44. `flutter run` or `flutter build` updates the Xcode project automatically.
- Plugins without SwiftPM support still fall back to CocoaPods. Keep the `Podfile` while any plugin needs it.
- The CocoaPods trunk became read-only in December 2026, so list plugins that still depend on it.
- Don't disable SwiftPM to hide an error.
- Guide: https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers

## UIScene (iOS)
- Since Flutter 3.41 eligible apps are migrated automatically. Look for `Finished migration to UIScene lifecycle` in the output.
- If the tool warns instead (usually a customised `AppDelegate`), follow the manual steps and move UI lifecycle code into the scene delegate.
- Guide: https://docs.flutter.dev/release/breaking-changes/uiscenedelegate

## Also check
- Deployment target in the Xcode project and `Podfile`: raise it if lower than the reference project's.
- Flavors: build each one with `--flavor <name>`.
- Keep bundle ID, team, entitlements and `Info.plist` permission strings unchanged.
