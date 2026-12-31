# Upgrading packages

1. `flutter pub outdated` — save the output for the report.
2. Safe pass: `flutter pub upgrade --tighten`, then `flutter analyze` and `flutter test`.
3. Preview majors: `flutter pub upgrade --major-versions --dry-run`.
4. For each major bump, read the package changelog on pub.dev for breaking changes.
5. Apply: `flutter pub upgrade --major-versions` (or add package names to upgrade a few at a time when many majors change).
6. `dart fix --apply`, then fix the remaining errors by following each package's migration guide.
7. If code generation is used (`build_runner` in dev_dependencies): `dart run build_runner build`.

## Watch for
- `dependency_overrides`, `git:` and `path:` dependencies are not moved forward by these commands. List them and ask before changing.
- Related packages move together (Firebase/FlutterFire, Riverpod and its generator, Bloc, Freezed and json_serializable). Upgrade each family in one command.
- Don't force a version with `dependency_overrides` to silence a conflict. Run `flutter pub deps` to find which package holds it back, and report it.
- Don't switch to prerelease versions unless the user asks.
- Keep `pubspec.lock` committed for apps.
