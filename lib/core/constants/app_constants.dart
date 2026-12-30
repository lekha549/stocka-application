/// Design tokens, layout breakpoints, and app-wide constants for Stocka.
abstract final class AppConstants {
  // App identity
  static const String appName = 'Stocka';
  static const String appVersion = '1.0.0';

  // Material 3 window size breakpoints (logical pixels)
  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 840;
  static const double maxContentWidth = 1200;

  // Spacing scale (4pt grid)
  static const double spaceXXS = 4;
  static const double spaceXS = 8;
  static const double spaceSM = 12;
  static const double spaceMD = 16;
  static const double spaceLG = 24;
  static const double spaceXL = 32;
  static const double spaceXXL = 48;

  // Border radii
  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 16;
  static const double radiusXL = 24;

  // Durations
  static const Duration fastAnimation = Duration(milliseconds: 180);
  static const Duration mediumAnimation = Duration(milliseconds: 280);

  // Inventory defaults
  static const int defaultLowStockThreshold = 10;
  static const String defaultCurrencySymbol = '₹';
}
