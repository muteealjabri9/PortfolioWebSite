---
name: flutter-upgrade
description: Upgrades an existing Flutter project to match the Flutter SDK installed on this machine, including Android (Gradle, AGP, Kotlin, Java), iOS/macOS (Swift Package Manager, UIScene), Dart SDK constraints, deprecated APIs and pub packages. Use when the user asks to upgrade, update, migrate or modernize a Flutter project or its dependencies, or when a build fails after a Flutter upgrade. Don't use for creating a new Flutter app or for adding a single package.
---

# Flutter project upgrade

## Rules

- **The installed SDK is the source of truth.** Take target versions from a fresh reference project (step 3), not from memory. The notes in `references/` were written for Flutter 3.50 (December 2026); if the SDK is newer, the reference project and https://docs.flutter.dev/release/breaking-changes win.
- Run `flutter upgrade` only if the user asks for the newest Flutter release. It changes the SDK for every project on the machine.
- If `.fvmrc` or `.fvm/` exists, prefix commands with `fvm` (`fvm flutter`, `fvm dart`). Ask before changing the pinned version.
- Edit existing build files in place. Never delete `android/`, `ios/` or other platform folders to regenerate them: signing, flavors, permissions and native code live there.
- Never bypass checks with `--android-skip-build-dependency-validation`.
- Don't commit or push unless the user asks.

## Workflow

Copy this checklist and tick it off. After each step that changes files, run `flutter pub get` and fix errors before moving on.

### 1. Safety
- [ ] Run `git status`. If there are uncommitted changes, stop and ask. If there is no Git repository, ask the user to back up the project first.
- [ ] Create a branch: `git switch -c chore/flutter-upgrade`.

### 2. Inspect
- [ ] `flutter --version` and `flutter doctor -v` (note the Flutter, Dart and Java versions).
- [ ] Read `pubspec.yaml`, `.metadata`, and the platform folders that exist.
- [ ] Record a baseline: `flutter pub get`, `flutter analyze`, `flutter test`. Save the failures so old problems aren't blamed on the upgrade.
- [ ] In a monorepo or pub workspace, list every package and upgrade shared packages before apps.

### 3. Create a reference project
- [ ] In a new temporary directory **outside** the project, run
  `flutter create --platforms=<platforms the project has> --org com.example --project-name ref_app ref_app`
- [ ] Compare its build files with the project's. Carry over version numbers and required settings only. Keep the project's application ID, signing, flavors, permissions and plugins.
- [ ] Delete the reference project when finished.

### 4. Dart and Flutter code
- [ ] In `pubspec.yaml`, set `environment.sdk` to the reference project's constraint.
- [ ] `dart fix --dry-run`, review, then `dart fix --apply`.
- [ ] Material/Cupertino imports: read `references/design-packages.md`.

### 5. Packages
- [ ] Read `references/packages.md` and follow it.

### 6. Platforms (only those present)
- [ ] Android: read `references/android.md`.
- [ ] iOS or macOS: read `references/ios-macos.md`.
- [ ] Web, Windows, Linux: compare with the reference project and apply required template changes.

### 7. Verify
- [ ] `flutter clean && flutter pub get`
- [ ] `flutter analyze` and `flutter test`; compare with the baseline.
- [ ] Build each platform this machine can build: `flutter build apk --debug`, `flutter build appbundle` (if release signing is set up), `flutter build ios --no-codesign` and `flutter build macos` (macOS only), `flutter build web`, `flutter build windows`, `flutter build linux`.
- [ ] Ask the user to run the app in debug mode and check the main screens.

### 8. Report
Give: Flutter/Dart version used; a table of changed tool and package versions (old → new); packages held back and why; builds run and their result; platforms **not** verified; manual follow-ups.

## If a step fails
Read the full error, fix the one cause, and rerun. If a plugin blocks the upgrade, check its changelog on pub.dev for a compatible version or a maintained replacement. Ask before replacing or removing a package. If the same error survives three attempts, stop and report it.
