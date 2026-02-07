import 'package:flutter/material.dart';

import 'responsive_layout.dart';

/// Wraps section content with responsive padding and optional max width.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding,
  });

  final Widget child;
  final double? maxWidth;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final effectiveMaxWidth = maxWidth ?? ResponsiveLayout.maxContentWidth;
    final effectivePadding = padding ??
        EdgeInsets.symmetric(horizontal: responsive.horizontalPadding);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
        child: Padding(
          padding: effectivePadding,
          child: child,
        ),
      ),
    );
  }
}
