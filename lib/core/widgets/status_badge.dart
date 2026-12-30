import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/theme/app_colors.dart';

enum StockStatusTone { healthy, warning, critical, neutral }

/// Pill badge communicating stock health harmonized with brown & cream themes.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.tone,
    this.icon,
  });

  final String label;
  final StockStatusTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    final (bg, fg, defaultIcon) = switch (tone) {
      StockStatusTone.healthy => (
          isDark
              ? AppColors.inStockContainerDark
              : AppColors.inStockContainerLight,
          isDark ? AppColors.inStockTextDark : AppColors.inStock,
          Icons.check_circle_rounded,
        ),
      StockStatusTone.warning => (
          isDark
              ? AppColors.lowStockContainerDark
              : AppColors.lowStockContainerLight,
          isDark ? AppColors.lowStockTextDark : AppColors.lowStock,
          Icons.timelapse_rounded,
        ),
      StockStatusTone.critical => (
          isDark
              ? AppColors.outOfStockContainerDark
              : AppColors.outOfStockContainerLight,
          isDark ? AppColors.outOfStockTextDark : AppColors.outOfStock,
          Icons.error_rounded,
        ),
      StockStatusTone.neutral => (
          colorScheme.surfaceContainerHighest,
          colorScheme.onSurfaceVariant,
          Icons.label_outline_rounded,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceXS + 2,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon ?? defaultIcon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}
