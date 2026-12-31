# material_ui and cupertino_ui

From Flutter 3.50, `package:flutter/material.dart` and `cupertino.dart` are deprecated in favour of the `material_ui` and `cupertino_ui` packages. Skip this file if the installed SDK is older.

**Before migrating**, tell the user this is a large change and check whether UI dependencies already support the new packages. If many don't, offer to postpone: the old imports still work, with deprecation warnings.

Note: a plain `dart fix --apply` may include this migration. If the user postpones, check the dry run and apply other fix codes one at a time with `--code=<name>`.

## Migrate
1. `dart fix --apply --code=migrate_design_widgets`
2. If `pubspec.yaml` wasn't updated: `flutter pub add material_ui` and/or `flutter pub add cupertino_ui`.
3. `dart fix --apply` again, then `flutter analyze`.

## Common problems
- `ambiguous_import` from `flutter_localizations`: remove that import or limit it with `show`.
- Localization delegates: use `GlobalMaterialLocalizations.delegates`.
- gen-l10n: needs Flutter 3.50.2 or later to generate the new delegates.
- A dependency still uses the old libraries: wrap the app in `MaterialApp.builder` with `MaterialUiCompatibilityBridge(child: child!)`. It does not fix every case (type mismatches, `Scaffold.of`, missing `Material` ancestor).
- Test in **debug** mode; missing-ancestor errors are debug assertions.

Guide: https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui
