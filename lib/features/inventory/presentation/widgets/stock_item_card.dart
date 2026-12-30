import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_assets.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/utils/currency_formatter.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/status_badge.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

/// Rounded card showcasing a SKU with category imagery, Hero tag, and animated stepper.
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
              Hero(
                tag: 'item-image-${item.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.radiusMD),
                  child: Image.asset(
                    AppAssets.forCategory(item.category),
                    width: 58,
                    height: 58,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 58,
                      height: 58,
                      color: colorScheme.primaryContainer,
                      child: Icon(
                        Icons.inventory_2_rounded,
                        color: colorScheme.primary,
                      ),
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
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(
                          Icons.qr_code_2_rounded,
                          size: 13,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${item.sku} · ${item.category}',
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    StatusBadge(label: item.status.label, tone: tone),
                  ],
                ),
              ),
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
                  color: colorScheme.primaryContainer.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(999),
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
                      child: AnimatedSwitcher(
                        duration: AppConstants.fastAnimation,
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Text(
                          '${item.quantity}',
                          key: ValueKey<int>(item.quantity),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colorScheme.primary,
                          ),
                        ),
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
}
