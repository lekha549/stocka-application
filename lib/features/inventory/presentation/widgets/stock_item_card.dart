import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/utils/currency_formatter.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/status_badge.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

/// Reusable card displaying a single SKU with status badge and quick stock controls.
class StockItemCard extends StatelessWidget {
  const StockItemCard({
    super.key,
    required this.item,
    required this.currencySymbol,
    required this.onTap,
    required this.onIncrement,
    required this.onDecrement,
  });

  final StockItem item;
  final String currencySymbol;
  final VoidCallback onTap;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tone = switch (item.status) {
      StockStatus.inStock => StockStatusTone.healthy,
      StockStatus.lowStock => StockStatusTone.warning,
      StockStatus.outOfStock => StockStatusTone.critical,
    };

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppConstants.spaceMD),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMD),
                ),
                child: Icon(
                  _categoryIcon(item.category),
                  color: colorScheme.primary,
                  size: 22,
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
                      '${item.sku} · ${item.category}',
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppConstants.spaceXS),
              StatusBadge(label: item.status.label, tone: tone),
            ],
          ),
          const SizedBox(height: AppConstants.spaceSM),
          const Divider(),
          const SizedBox(height: AppConstants.spaceSM),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      CurrencyFormatter.format(
                        item.unitPrice,
                        symbol: currencySymbol,
                        decimalDigits: 0,
                      ),
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      'Value: ${CurrencyFormatter.formatCompact(item.totalValue, symbol: currencySymbol)}',
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSM + 2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Decrease quantity',
                      visualDensity: VisualDensity.compact,
                      onPressed: item.quantity > 0 ? onDecrement : null,
                      icon: const Icon(Icons.remove_rounded, size: 18),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        '${item.quantity}',
                        style: theme.textTheme.labelLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Increase quantity',
                      visualDensity: VisualDensity.compact,
                      onPressed: onIncrement,
                      icon: const Icon(Icons.add_rounded, size: 18),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static IconData _categoryIcon(String category) => switch (category.toLowerCase()) {
        'electronics' => Icons.devices_other_rounded,
        'packaging' => Icons.inventory_2_rounded,
        'hardware' => Icons.handyman_rounded,
        'office' => Icons.description_rounded,
        _ => Icons.category_rounded,
      };
}
