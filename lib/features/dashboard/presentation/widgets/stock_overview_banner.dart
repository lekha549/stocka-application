import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_assets.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/theme/app_colors.dart';
import 'package:stocka/core/widgets/screen_header_banner.dart';

/// Editorial brown & cream hero banner for the Stocka dashboard.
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
    return ScreenHeaderBanner(
      imageAsset: AppAssets.dashboardHero,
      badgeLabel: '${AppStrings.appName.toUpperCase()} STUDIO',
      badgeIcon: Icons.warehouse_rounded,
      title: AppStrings.welcomeTitle,
      subtitle: attentionCount > 0
          ? '$attentionCount ${attentionCount == 1 ? 'item needs' : 'items need'} restock attention today.'
          : AppStrings.allStockHealthy,
      height: 204,
      actions: Wrap(
        spacing: AppConstants.spaceSM,
        runSpacing: AppConstants.spaceXS,
        children: [
          FilledButton.icon(
            onPressed: onAddItem,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.lightBackground,
              foregroundColor: AppColors.darkRoast,
              minimumSize: const Size(0, 44),
            ),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text(AppStrings.addNewItem),
          ),
          OutlinedButton.icon(
            onPressed: onOpenInventory,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.lightSurface,
              minimumSize: const Size(0, 44),
              side: BorderSide(
                color: AppColors.lightSurface.withValues(alpha: 0.55),
              ),
            ),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: const Text('Browse Inventory'),
          ),
        ],
      ),
    );
  }
}
