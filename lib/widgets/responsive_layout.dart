import 'package:flutter/material.dart';

/// 8px spacing grid for consistent padding/margins.
const double spacingUnit = 8;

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

  /// Horizontal padding for content (responsive, 8px grid).
  double get horizontalPadding {
    if (isMobile) return spacingUnit * 2; // 16
    if (isTablet) return spacingUnit * 3; // 24
    return spacingUnit * 4; // 32
  }

  /// Section spacing (vertical gap between sections, 8px grid).
  double get sectionSpacing {
    if (isMobile) return spacingUnit * 6; // 48
    if (isTablet) return spacingUnit * 8; // 64
    return spacingUnit * 10; // 80
  }
}

/// Extension for convenient access.
extension ResponsiveLayoutExtension on BuildContext {
  ResponsiveLayout get responsive => ResponsiveLayout(this);
}
