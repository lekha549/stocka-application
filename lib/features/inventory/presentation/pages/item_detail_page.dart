import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_assets.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/theme/app_colors.dart';
import 'package:stocka/core/utils/currency_formatter.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/animated_entrance.dart';
import 'package:stocka/core/widgets/app_button.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/status_badge.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:stocka/features/inventory/presentation/pages/add_edit_item_page.dart';

/// Detailed product view featuring a Hero studio photo, animated counter, and actions.
class ItemDetailPage extends StatelessWidget {
  const ItemDetailPage({
    super.key,
    required this.itemId,
    required this.controller,
    required this.currencySymbol,
    required this.defaultThreshold,
  });

  final String itemId;
  final InventoryController controller;
  final String currencySymbol;
  final int defaultThreshold;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final item = controller.findById(itemId);
        if (item == null) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.itemDetailsTitle)),
            body:
                const Center(child: Text('This item is no longer available.')),
          );
        }

        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final isDark = theme.brightness == Brightness.dark;
        final tone = switch (item.status) {
          StockStatus.inStock => StockStatusTone.healthy,
          StockStatus.lowStock => StockStatusTone.warning,
          StockStatus.outOfStock => StockStatusTone.critical,
        };

        return Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.itemDetailsTitle),
            actions: [
              IconButton(
                tooltip: 'Edit item',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AddEditItemPage(
                      controller: controller,
                      currencySymbol: currencySymbol,
                      defaultThreshold: defaultThreshold,
                      existingItem: item,
                    ),
                  ),
                ),
                icon: const Icon(Icons.edit_rounded),
              ),
              IconButton(
                tooltip: 'Delete item',
                onPressed: () => _confirmDelete(context, item),
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
          ),
          body: SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 740),
                child: ListView(
                  padding: EdgeInsets.all(context.horizontalPadding),
                  children: [
                    Hero(
                      tag: 'item-image-${item.id}',
                      child: Container(
                        height: 220,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusXL),
                          boxShadow: [
                            BoxShadow(
                              color: isDark
                                  ? AppColors.darkShadow
                                  : AppColors.lightShadow,
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusXL),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                AppAssets.forCategory(item.category),
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  color: colorScheme.primaryContainer,
                                  child: Icon(
                                    Icons.inventory_2_rounded,
                                    size: 56,
                                    color: colorScheme.primary,
                                  ),
                                ),
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      AppColors.roastDeepest
                                          .withValues(alpha: 0.72),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: AppConstants.spaceMD,
                                right: AppConstants.spaceMD,
                                bottom: AppConstants.spaceMD,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.category.toUpperCase(),
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                          color: AppColors.caramelLight,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                    ),
                                    StatusBadge(
                                      label: item.status.label,
                                      tone: tone,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceMD),
                    AnimatedEntrance(
                      child: AppCard(
                        padding: const EdgeInsets.all(AppConstants.spaceLG),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: AppConstants.spaceXXS),
                            Row(
                              children: [
                                Icon(
                                  Icons.qr_code_2_rounded,
                                  size: 16,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'SKU: ${item.sku}',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spaceLG),
                            Container(
                              padding:
                                  const EdgeInsets.all(AppConstants.spaceMD),
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer
                                    .withValues(alpha: 0.55),
                                borderRadius: BorderRadius.circular(
                                  AppConstants.radiusMD,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Available Quantity',
                                          style: theme.textTheme.bodySmall,
                                        ),
                                        AnimatedSwitcher(
                                          duration: AppConstants.fastAnimation,
                                          child: Text(
                                            '${item.quantity} units',
                                            key: ValueKey<int>(item.quantity),
                                            style: theme
                                                .textTheme.headlineMedium
                                                ?.copyWith(
                                              color: colorScheme.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton.filledTonal(
                                    tooltip: 'Remove 1',
                                    onPressed: item.quantity > 0
                                        ? () => controller.adjustQuantity(
                                              item.id,
                                              -1,
                                            )
                                        : null,
                                    icon: const Icon(Icons.remove_rounded),
                                  ),
                                  const SizedBox(width: AppConstants.spaceXS),
                                  IconButton.filled(
                                    tooltip: 'Add 1',
                                    onPressed: () =>
                                        controller.adjustQuantity(item.id, 1),
                                    icon: const Icon(Icons.add_rounded),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceMD),
                    AnimatedEntrance(
                      delay: const Duration(milliseconds: 80),
                      child: AppCard(
                        child: Column(
                          children: [
                            _DetailRow(
                              icon: Icons.category_rounded,
                              label: 'Category',
                              value: item.category,
                            ),
                            const Divider(height: 24),
                            _DetailRow(
                              icon: Icons.payments_rounded,
                              label: 'Unit Price',
                              value: CurrencyFormatter.format(
                                item.unitPrice,
                                symbol: currencySymbol,
                              ),
                            ),
                            const Divider(height: 24),
                            _DetailRow(
                              icon: Icons.account_balance_wallet_rounded,
                              label: 'Total Stock Value',
                              value: CurrencyFormatter.format(
                                item.totalValue,
                                symbol: currencySymbol,
                              ),
                            ),
                            const Divider(height: 24),
                            _DetailRow(
                              icon: Icons.notifications_active_rounded,
                              label: 'Low Stock Threshold',
                              value: '${item.lowStockThreshold} units',
                            ),
                            const Divider(height: 24),
                            _DetailRow(
                              icon: Icons.local_shipping_rounded,
                              label: 'Supplier',
                              value: item.supplier,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (item.notes.trim().isNotEmpty) ...[
                      const SizedBox(height: AppConstants.spaceMD),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.notes_rounded,
                                  size: 18,
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Notes',
                                  style: theme.textTheme.titleSmall,
                                ),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spaceXS),
                            Text(
                              item.notes,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: AppConstants.spaceLG),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: 'Restock +10',
                            icon: Icons.add_box_rounded,
                            variant: AppButtonVariant.tonal,
                            onPressed: () =>
                                controller.adjustQuantity(item.id, 10),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceSM),
                        Expanded(
                          child: AppButton(
                            label: 'Edit Item',
                            icon: Icons.edit_rounded,
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => AddEditItemPage(
                                  controller: controller,
                                  currencySymbol: currencySymbol,
                                  defaultThreshold: defaultThreshold,
                                  existingItem: item,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(BuildContext context, StockItem item) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.deleteConfirmTitle),
        content: Text(
          '${AppStrings.deleteConfirmMessage}\n\nItem: ${item.name}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );

    if (shouldDelete != true || !context.mounted) return;
    final error = await controller.removeItem(item.id);
    if (!context.mounted) return;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted "${item.name}".')),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(label, style: theme.textTheme.bodyMedium),
        ),
        Flexible(
          child: Text(
            value,
            style: theme.textTheme.titleSmall,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
