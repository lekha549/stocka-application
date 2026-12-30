import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/status_badge.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

/// Compact alert tile for items that are low or out of stock.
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
        horizontal: AppConstants.spaceMD,
        vertical: AppConstants.spaceSM,
      ),
      child: Row(
        children: [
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
          const SizedBox(width: AppConstants.spaceXS),
          IconButton(
            tooltip: 'Quick restock +10',
            onPressed: onRestock,
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ],
      ),
    );
  }
}
