import 'package:flutter/material.dart';

/// Breakpoints: mobile < 600, tablet 600–900, web > 900.
class ResponsiveLayout {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double maxContentWidth = 1200;

  final BuildContext context;

  ResponsiveLayout(this.context);

  double get width => MediaQuery.sizeOf(context).width;

  bool get isMobile => width < mobileBreakpoint;
  bool get isTablet => width >= mobileBreakpoint && width < tabletBreakpoint;
  bool get isWeb => width >= tabletBreakpoint;

  /// Number of columns for grids (e.g. projects, featured cards).
  int get gridColumns {
    if (isMobile) return 1;
    if (isTablet) return 2;
    return 3;
  }

  /// Horizontal padding for content (responsive).
  double get horizontalPadding {
    if (isMobile) return 16;
    if (isTablet) return 24;
    return 32;
  }

  /// Section spacing (vertical gap between sections).
  double get sectionSpacing {
    if (isMobile) return 48;
    if (isTablet) return 64;
    return 80;
  }
}

/// Extension for convenient access.
extension ResponsiveLayoutExtension on BuildContext {
  ResponsiveLayout get responsive => ResponsiveLayout(this);
}
