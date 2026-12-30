import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/theme/app_colors.dart';

enum StockStatusTone { healthy, warning, critical, neutral }

/// Pill badge communicating stock health or metadata cleanly.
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

    final (bg, fg) = switch (tone) {
      StockStatusTone.healthy => (
          isDark
              ? AppColors.inStockContainerDark
              : AppColors.inStockContainerLight,
          isDark ? const Color(0xFF86EFAC) : AppColors.inStock,
        ),
      StockStatusTone.warning => (
          isDark
              ? AppColors.lowStockContainerDark
              : AppColors.lowStockContainerLight,
          isDark ? const Color(0xFFFCD34D) : AppColors.lowStock,
        ),
      StockStatusTone.critical => (
          isDark
              ? AppColors.outOfStockContainerDark
              : AppColors.outOfStockContainerLight,
          isDark ? const Color(0xFFFCA5A5) : AppColors.outOfStock,
        ),
      StockStatusTone.neutral => (
          colorScheme.surfaceContainerHighest,
          colorScheme.onSurfaceVariant,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceXS + 2,
        vertical: AppConstants.spaceXXS,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}
