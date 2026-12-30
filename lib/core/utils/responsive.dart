import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';

/// Material 3 window size classes for adaptive layouts.
enum WindowSizeClass {
  compact,
  medium,
  expanded;

  static WindowSizeClass fromWidth(double width) {
    if (width >= AppConstants.expandedBreakpoint) {
      return WindowSizeClass.expanded;
    }
    if (width >= AppConstants.compactBreakpoint) {
      return WindowSizeClass.medium;
    }
    return WindowSizeClass.compact;
  }
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  WindowSizeClass get windowSizeClass =>
      WindowSizeClass.fromWidth(screenWidth);

  bool get isCompact => windowSizeClass == WindowSizeClass.compact;
  bool get isMedium => windowSizeClass == WindowSizeClass.medium;
  bool get isExpanded => windowSizeClass == WindowSizeClass.expanded;

  /// Horizontal page padding scaled to the current Material 3 window class.
  double get horizontalPadding => switch (windowSizeClass) {
        WindowSizeClass.compact => AppConstants.spaceMD,
        WindowSizeClass.medium => AppConstants.spaceLG,
        WindowSizeClass.expanded => AppConstants.spaceXL,
      };

  /// Number of dashboard KPI grid columns for the current viewport.
  int get metricColumns => switch (windowSizeClass) {
        WindowSizeClass.compact => 2,
        WindowSizeClass.medium => 3,
        WindowSizeClass.expanded => 4,
      };

  /// Number of inventory card columns for the current viewport.
  int get inventoryColumns => switch (windowSizeClass) {
        WindowSizeClass.compact => 1,
        WindowSizeClass.medium => 2,
        WindowSizeClass.expanded => 3,
      };
}
