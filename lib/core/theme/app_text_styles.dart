import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';

/// Refined editorial typography pairing Playfair Display headings
/// with crisp Plus Jakarta Sans body and UI controls.
abstract final class AppTextStyles {
  static TextTheme buildTextTheme(ColorScheme colorScheme) {
    final onSurface = colorScheme.onSurface;
    final onSurfaceVariant = colorScheme.onSurfaceVariant;

    return TextTheme(
      displaySmall: TextStyle(
        fontFamily: AppConstants.displayFont,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        height: 1.15,
        color: onSurface,
      ),
      headlineLarge: TextStyle(
        fontFamily: AppConstants.displayFont,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        height: 1.2,
        color: onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: AppConstants.displayFont,
        fontSize: 23,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        height: 1.22,
        color: onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: AppConstants.displayFont,
        fontSize: 21,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: onSurface,
      ),
      titleMedium: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
        color: onSurface,
      ),
      titleSmall: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      bodyLarge: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.48,
        color: onSurface,
      ),
      bodyMedium: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.42,
        color: onSurfaceVariant,
      ),
      bodySmall: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.35,
        color: onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.15,
        color: onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.25,
        color: onSurface,
      ),
      labelSmall: TextStyle(
        fontFamily: AppConstants.bodyFont,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.35,
        color: onSurfaceVariant,
      ),
    );
  }
}
