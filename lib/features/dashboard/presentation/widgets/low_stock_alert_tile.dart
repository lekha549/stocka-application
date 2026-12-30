import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_assets.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/status_badge.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

/// Rounded alert tile displaying a product thumbnail, status pill, and quick restock.
class LowStockAlertTile extends StatelessWidget {
  const LowStockAlertTile({
    super.key,
    required this.item,
    required this.onTap,
    required this.onRestock,
  });

  final StockItem item;
  final VoidCallback onTap;
  final VoidCallback onRestock;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCritical = item.status == StockStatus.outOfStock;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceSM,
        vertical: AppConstants.spaceSM,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusSM),
            child: Image.asset(
              AppAssets.forCategory(item.category),
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 48,
                height: 48,
                color: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.inventory_2_rounded,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppConstants.spaceSM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: theme.textTheme.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${item.sku} · ${item.quantity} left (min ${item.lowStockThreshold})',
                  style: theme.textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.spaceXS),
          StatusBadge(
            label: isCritical ? 'Out' : 'Low',
            tone: isCritical ? StockStatusTone.critical : StockStatusTone.warning,
          ),
          const SizedBox(width: 2),
          IconButton(
            tooltip: 'Quick restock +10',
            onPressed: onRestock,
            color: theme.colorScheme.primary,
            icon: const Icon(Icons.add_circle_rounded),
          ),
        ],
      ),
    );
  }
}
