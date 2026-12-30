/// Design tokens, layout breakpoints, and app-wide constants for Stocka.
abstract final class AppConstants {
  // App identity
  static const String appName = 'Stocka';
  static const String appVersion = '1.1.0';

  // Typography families bundled in assets/fonts/
  static const String displayFont = 'PlayfairDisplay';
  static const String bodyFont = 'PlusJakartaSans';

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

  // Generous rounded corners for Stocka's luxury brown & cream UI
  static const double radiusSM = 12;
  static const double radiusMD = 16;
  static const double radiusLG = 22;
  static const double radiusXL = 28;

  // Animation curves & durations
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 360);
  static const Duration slowAnimation = Duration(milliseconds: 520);

  // Inventory defaults
  static const int defaultLowStockThreshold = 10;
  static const String defaultCurrencySymbol = '₹';
}
