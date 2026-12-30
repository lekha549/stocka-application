import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/utils/currency_formatter.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/app_button.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/status_badge.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:stocka/features/inventory/presentation/pages/add_edit_item_page.dart';

/// Detailed view for inspecting, adjusting, editing, or deleting a stock item.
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
            body: const Center(child: Text('This item is no longer available.')),
          );
        }

        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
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
                icon: const Icon(Icons.edit_outlined),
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
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: EdgeInsets.all(context.horizontalPadding),
                  children: [
                    AppCard(
                      padding: const EdgeInsets.all(AppConstants.spaceLG),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: theme.textTheme.headlineMedium,
                                    ),
                                    const SizedBox(height: AppConstants.spaceXXS),
                                    Text(
                                      'SKU: ${item.sku}',
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              StatusBadge(
                                label: item.status.label,
                                tone: tone,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.spaceLG),
                          Container(
                            padding: const EdgeInsets.all(AppConstants.spaceMD),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer
                                  .withValues(alpha: 0.45),
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusMD),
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
                                      Text(
                                        '${item.quantity} units',
                                        style: theme.textTheme.headlineMedium
                                            ?.copyWith(
                                          color: colorScheme.primary,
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
                    const SizedBox(height: AppConstants.spaceMD),
                    AppCard(
                      child: Column(
                        children: [
                          _DetailRow(label: 'Category', value: item.category),
                          const Divider(height: 24),
                          _DetailRow(
                            label: 'Unit Price',
                            value: CurrencyFormatter.format(
                              item.unitPrice,
                              symbol: currencySymbol,
                            ),
                          ),
                          const Divider(height: 24),
                          _DetailRow(
                            label: 'Total Stock Value',
                            value: CurrencyFormatter.format(
                              item.totalValue,
                              symbol: currencySymbol,
                            ),
                          ),
                          const Divider(height: 24),
                          _DetailRow(
                            label: 'Low Stock Threshold',
                            value: '${item.lowStockThreshold} units',
                          ),
                          const Divider(height: 24),
                          _DetailRow(label: 'Supplier', value: item.supplier),
                        ],
                      ),
                    ),
                    if (item.notes.trim().isNotEmpty) ...[
                      const SizedBox(height: AppConstants.spaceMD),
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notes',
                              style: theme.textTheme.titleSmall,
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
                            icon: Icons.add_box_outlined,
                            variant: AppButtonVariant.tonal,
                            onPressed: () =>
                                controller.adjustQuantity(item.id, 10),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceSM),
                        Expanded(
                          child: AppButton(
                            label: 'Edit Item',
                            icon: Icons.edit_outlined,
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
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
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
