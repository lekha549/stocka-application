import 'package:material_ui/material_ui.dart';

/// Premium Espresso Brown & Warm Cream color tokens for Stocka's Material 3 themes.
abstract final class AppColors {
  // Signature Espresso & Caramel Brand Palette
  static const Color espresso = Color(0xFF5C3A21);
  static const Color darkRoast = Color(0xFF3A2213);
  static const Color roastDeepest = Color(0xFF23140B);
  static const Color caramel = Color(0xFFB07B4B);
  static const Color caramelLight = Color(0xFFD8A878);
  static const Color bronze = Color(0xFF8C5E3C);
  static const Color latte = Color(0xFFC8A98B);

  // Light Mode: Warm Cream & Soft Ivory
  static const Color lightBackground = Color(0xFFF8F3EC);
  static const Color lightSurface = Color(0xFFFFFDF9);
  static const Color lightSurfaceAlt = Color(0xFFF1E8DB);
  static const Color lightBorder = Color(0xFFE2D4C0);
  static const Color lightTextPrimary = Color(0xFF2B1B12);
  static const Color lightTextMuted = Color(0xFF7A6352);
  static const Color lightShadow = Color(0x183B2314);

  // Dark Mode: Rich Roast & Soft Cream Ink
  static const Color darkBackground = Color(0xFF18110C);
  static const Color darkSurface = Color(0xFF231912);
  static const Color darkSurfaceAlt = Color(0xFF2E2118);
  static const Color darkBorder = Color(0xFF453326);
  static const Color darkTextPrimary = Color(0xFFF7EFE4);
  static const Color darkTextMuted = Color(0xFFBDA995);
  static const Color darkShadow = Color(0x45000000);

  // Stock Health Status Colors (harmonized with brown & cream)
  static const Color inStock = Color(0xFF2F6F4E);
  static const Color inStockContainerLight = Color(0xFFE1F0E7);
  static const Color inStockContainerDark = Color(0xFF1B3527);
  static const Color inStockTextDark = Color(0xFF93D9B2);

  static const Color lowStock = Color(0xFFB5671B);
  static const Color lowStockContainerLight = Color(0xFFFBEAD5);
  static const Color lowStockContainerDark = Color(0xFF3E2712);
  static const Color lowStockTextDark = Color(0xFFF6C28B);

  static const Color outOfStock = Color(0xFFA33228);
  static const Color outOfStockContainerLight = Color(0xFFF8DFDC);
  static const Color outOfStockContainerDark = Color(0xFF401B18);
  static const Color outOfStockTextDark = Color(0xFFF3A79F);
}
