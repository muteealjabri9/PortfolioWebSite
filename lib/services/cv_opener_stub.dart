import 'package:flutter/material.dart';

/// Stub for web: opening CV from assets is not supported.
Future<void> openCvFromAsset(BuildContext context, String assetPath) async {
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'CV from assets is not supported on web. Use a full URL in cv_url in data.json.',
        ),
      ),
    );
  }
}
