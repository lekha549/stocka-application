import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/theme/app_colors.dart';
import 'package:stocka/core/widgets/app_button.dart';

/// Hero overview banner on the dashboard featuring Stocka's brand gradient.
class StockOverviewBanner extends StatelessWidget {
  const StockOverviewBanner({
    super.key,
    required this.attentionCount,
    required this.onAddItem,
    required this.onOpenInventory,
  });

  final int attentionCount;
  final VoidCallback onAddItem;
  final VoidCallback onOpenInventory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppConstants.spaceLG),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusXL),
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF0F3D39), Color(0xFF0A2422)]
              : const [AppColors.seed, AppColors.brandDeep],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppConstants.spaceXS),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSM + 2),
                ),
                child: const Icon(
                  Icons.warehouse_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppConstants.spaceXS),
              Text(
                AppStrings.appName,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceMD),
          Text(
            AppStrings.welcomeTitle,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppConstants.spaceXXS),
          Text(
            attentionCount > 0
                ? '$attentionCount ${attentionCount == 1 ? 'item needs' : 'items need'} restock attention.'
                : AppStrings.allStockHealthy,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: AppConstants.spaceMD),
          Wrap(
            spacing: AppConstants.spaceSM,
            runSpacing: AppConstants.spaceXS,
            children: [
              AppButton(
                label: AppStrings.addNewItem,
                icon: Icons.add_rounded,
                variant: AppButtonVariant.tonal,
                onPressed: onAddItem,
              ),
              OutlinedButton.icon(
                onPressed: onOpenInventory,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.white.withValues(alpha: 0.45),
                  ),
                ),
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: const Text('Browse Inventory'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
