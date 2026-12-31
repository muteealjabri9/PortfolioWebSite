import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/personal_info.dart';
import 'animate_when_visible.dart';
import 'responsive_layout.dart';
import 'section_container.dart';

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({super.key, required this.personalInfo});

  final PersonalInfo personalInfo;

  Future<void> _launchUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
  IconData _iconFor(String name) {
    switch (name.toLowerCase()) {
      case 'linkedin':
        return Icons.business_center;
      case 'github':
        return Icons.code;
      case 'twitter':
      case 'x':
        return Icons.campaign;
      case 'instagram':
        return Icons.camera_alt;
      case 'facebook':
        return Icons.share;
      default:
        return Icons.link;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final responsive = context.responsive;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: spacingUnit * 6,
        horizontal: responsive.horizontalPadding,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      ),
      child: SectionContainer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/new-logo.png',
              height: 36,
              fit: BoxFit.contain,
            ),
            SizedBox(height: spacingUnit * 2),
            if (personalInfo.socialMedia.isNotEmpty) ...[
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: personalInfo.socialMedia.toList().asMap().entries.map((entry) {
                  final index = entry.key;
                  final link = entry.value;
                  final isAsset = link.icon.startsWith('assets/');
                  final isSvg = link.icon.toLowerCase().endsWith('.svg');
                  Widget iconWidget;
                  if (isAsset && isSvg) {
                    iconWidget = SvgPicture.asset(
                      link.icon,
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      placeholderBuilder: (_) => Icon(_iconFor(link.name), size: 24),
                    );
                  } else if (isAsset) {
                    iconWidget = Image.asset(
                      link.icon,
                      width: 24,
                      height: 24,
                      errorBuilder: (_, _, _) => Icon(_iconFor(link.name), size: 24),
                    );
                  } else {
                    iconWidget = Icon(_iconFor(link.name));
                  }
                  return AnimateWhenVisible(
                    delayMs: 100 * (index + 1),
                    durationMs: 520,
                    curve: Curves.easeOutCubic,
                    child: IconButton(
                      icon: iconWidget,
                      onPressed: () => _launchUrl(link.url),
                      tooltip: link.name,
                      style: IconButton.styleFrom(
                        backgroundColor: theme.colorScheme.surfaceContainerHighest,
                        side: BorderSide(
                          color: theme.colorScheme.primary.withValues(alpha: 0.25),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              )
              // Wrap(
              //   spacing: spacingUnit * 2,
              //   runSpacing: spacingUnit,
              //   alignment: WrapAlignment.center,
              //   children: personalInfo.socialMedia.map((link) {
              //     return IconButton(
              //       icon: const Icon(Icons.link),
              //       onPressed: () => _launchUrl(link.url),
              //       tooltip: link.name,
              //     );
              //   }).toList(),
              // ),
              ,SizedBox(height: spacingUnit * 2),
            ],
            // Text(
            //   'Built with Flutter',
            //   style: theme.textTheme.bodySmall?.copyWith(
            //     color: theme.colorScheme.onSurfaceVariant,
            //   ),
            // ),
            // SizedBox(height: spacingUnit),
            Text(
              '© ${DateTime.now().year} ${personalInfo.name}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: spacingUnit * 4),
          ],
        ),
      ),
    );
  }
}
