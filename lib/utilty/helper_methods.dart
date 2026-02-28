import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openUrl(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

IconData iconForUrlName(String name) {
  switch (name.toLowerCase()) {
    case 'github':
      return Icons.code;
    case 'website':
      return Icons.language;
    case 'demo':
      return Icons.play_circle_filled;
    case 'google play':
      return Icons.play_circle_filled;
    default:
      return Icons.link;
  }
}
