import 'package:flutter/material.dart';

enum ScreenSize { compact, medium, expanded }

/// Helpers combining MediaQuery (screen-level scaling) and LayoutBuilder (parent constraints).
class Responsive {
  Responsive._();

  static ScreenSize screenSizeOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 840) return ScreenSize.expanded;
    if (width >= 600) return ScreenSize.medium;
    return ScreenSize.compact;
  }

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 840) return 32;
    if (width >= 600) return 24;
    return 16;
  }

  static double scaleFont(BuildContext context, double baseSize) {
    final width = MediaQuery.sizeOf(context).width;
    final factor = (width / 390.0).clamp(0.88, 1.2);
    return baseSize * factor;
  }

  /// Determines grid column count from a LayoutBuilder's available width.
  static int gridColumns(double maxWidth) {
    if (maxWidth >= 900) return 3;
    if (maxWidth >= 560) return 2;
    return 1;
  }
}
