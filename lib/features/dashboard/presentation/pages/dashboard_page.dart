import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/theme/app_colors.dart';
import 'package:stocka/core/utils/currency_formatter.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/app_error_view.dart';
import 'package:stocka/core/widgets/app_loading_indicator.dart';
import 'package:stocka/core/widgets/app_section_header.dart';
import 'package:stocka/core/widgets/metric_stat_card.dart';
import 'package:stocka/features/dashboard/presentation/widgets/low_stock_alert_tile.dart';
import 'package:stocka/features/dashboard/presentation/widgets/stock_overview_banner.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:stocka/features/inventory/presentation/widgets/stock_item_card.dart';

/// Responsive home dashboard summarizing stock metrics, alerts, and highlights.
class DashboardPage extends StatelessWidget {
  const DashboardPage({
    super.key,
    required this.controller,
    required this.currencySymbol,
    required this.onAddItem,
    required this.onOpenInventory,
    required this.onOpenItem,
  });

  final InventoryController controller;
  final String currencySymbol;
  final VoidCallback onAddItem;
  final VoidCallback onOpenInventory;
  final ValueChanged<StockItem> onOpenItem;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.isLoading && controller.allItems.isEmpty) {
          return const AppLoadingIndicator(message: 'Preparing dashboard...');
        }

        if (controller.errorMessage != null && controller.allItems.isEmpty) {
          return AppErrorView(
            message: controller.errorMessage!,
            onRetry: controller.loadItems,
          );
        }

        final hPad = context.horizontalPadding;
        final metricCols = context.metricColumns;
        final alerts = controller.attentionItems;
        final highlights = controller.allItems.take(4).toList(growable: false);

        final metrics = [
          MetricStatCard(
            label: AppStrings.totalItems,
            value: '${controller.totalSkus}',
            icon: Icons.layers_outlined,
            subtitle: '${controller.categories.length - 1} categories',
            onTap: onOpenInventory,
          ),
          MetricStatCard(
            label: AppStrings.totalUnits,
            value: '${controller.totalUnits}',
            icon: Icons.inventory_2_outlined,
            accentColor: AppColors.inStock,
            subtitle: 'Across all SKUs',
            onTap: onOpenInventory,
          ),
          MetricStatCard(
            label: AppStrings.stockValue,
            value: CurrencyFormatter.formatCompact(
              controller.totalInventoryValue,
              symbol: currencySymbol,
            ),
            icon: Icons.account_balance_wallet_outlined,
            accentColor: AppColors.brandAccent,
            subtitle: 'Estimated total',
          ),
          MetricStatCard(
            label: 'Need Restock',
            value: '${alerts.length}',
            icon: Icons.warning_amber_rounded,
            accentColor:
                alerts.isEmpty ? AppColors.inStock : AppColors.lowStock,
            subtitle: '${controller.outOfStockCount} out of stock',
            onTap: onOpenInventory,
          ),
        ];

        return RefreshIndicator(
          onRefresh: controller.loadItems,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              hPad,
              AppConstants.spaceMD,
              hPad,
              AppConstants.spaceXL,
            ),
            children: [
              StockOverviewBanner(
                attentionCount: alerts.length,
                onAddItem: onAddItem,
                onOpenInventory: onOpenInventory,
              ),
              const SizedBox(height: AppConstants.spaceLG),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: metrics.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: metricCols,
                  crossAxisSpacing: AppConstants.spaceSM,
                  mainAxisSpacing: AppConstants.spaceSM,
                  mainAxisExtent: 140,
                ),
                itemBuilder: (context, index) => metrics[index],
              ),
              const SizedBox(height: AppConstants.spaceLG),
              AppSectionHeader(
                title: AppStrings.lowStockAlerts,
                actionLabel: AppStrings.viewInventory,
                onAction: onOpenInventory,
              ),
              const SizedBox(height: AppConstants.spaceXS),
              if (alerts.isEmpty)
                AppCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        color: AppColors.inStock,
                      ),
                      const SizedBox(width: AppConstants.spaceSM),
                      Expanded(
                        child: Text(
                          AppStrings.allStockHealthy,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < alerts.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppConstants.spaceXS),
                      LowStockAlertTile(
                        item: alerts[i],
                        onTap: () => onOpenItem(alerts[i]),
                        onRestock: () => controller.adjustQuantity(
                          alerts[i].id,
                          10,
                        ),
                      ),
                    ],
                  ],
                ),
              const SizedBox(height: AppConstants.spaceLG),
              AppSectionHeader(
                title: AppStrings.recentItems,
                actionLabel: AppStrings.viewInventory,
                onAction: onOpenInventory,
              ),
              const SizedBox(height: AppConstants.spaceXS),
              if (context.isCompact)
                Column(
                  children: [
                    for (var i = 0; i < highlights.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppConstants.spaceSM),
                      StockItemCard(
                        item: highlights[i],
                        currencySymbol: currencySymbol,
                        onTap: () => onOpenItem(highlights[i]),
                        onIncrement: () =>
                            controller.adjustQuantity(highlights[i].id, 1),
                        onDecrement: () =>
                            controller.adjustQuantity(highlights[i].id, -1),
                      ),
                    ],
                  ],
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: highlights.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: AppConstants.spaceSM,
                    mainAxisSpacing: AppConstants.spaceSM,
                    mainAxisExtent: 168,
                  ),
                  itemBuilder: (context, index) {
                    final item = highlights[index];
                    return StockItemCard(
                      item: item,
                      currencySymbol: currencySymbol,
                      onTap: () => onOpenItem(item),
                      onIncrement: () => controller.adjustQuantity(item.id, 1),
                      onDecrement: () => controller.adjustQuantity(item.id, -1),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
