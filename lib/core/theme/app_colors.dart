import 'package:material_ui/material_ui.dart';

/// Semantic color tokens for Stocka's Material 3 light and dark themes.
abstract final class AppColors {
  // Brand seed (deep teal-emerald for clarity and inventory trust)
  static const Color seed = Color(0xFF0F766E);
  static const Color brandAccent = Color(0xFF14B8A6);
  static const Color brandDeep = Color(0xFF115E59);

  // Light semantic surfaces & borders
  static const Color lightBackground = Color(0xFFF4F7F6);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFECF2F1);
  static const Color lightBorder = Color(0xFFD5E1DF);

  // Dark semantic surfaces & borders
  static const Color darkBackground = Color(0xFF0B1413);
  static const Color darkSurface = Color(0xFF121F1D);
  static const Color darkSurfaceAlt = Color(0xFF1A2B29);
  static const Color darkBorder = Color(0xFF28403D);

  // Stock health semantic status colors
  static const Color inStock = Color(0xFF15803D);
  static const Color inStockContainerLight = Color(0xFFDCFCE7);
  static const Color inStockContainerDark = Color(0xFF143522);

  static const Color lowStock = Color(0xFFB45309);
  static const Color lowStockContainerLight = Color(0xFFFEF3C7);
  static const Color lowStockContainerDark = Color(0xFF3A280C);

  static const Color outOfStock = Color(0xFFB91C1C);
  static const Color outOfStockContainerLight = Color(0xFFFEE2E2);
  static const Color outOfStockContainerDark = Color(0xFF3E1818);
}
