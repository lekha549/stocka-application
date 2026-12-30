import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_assets.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/animated_entrance.dart';
import 'package:stocka/core/widgets/app_empty_state.dart';
import 'package:stocka/core/widgets/app_error_view.dart';
import 'package:stocka/core/widgets/app_loading_indicator.dart';
import 'package:stocka/core/widgets/app_search_bar.dart';
import 'package:stocka/core/widgets/screen_header_banner.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:stocka/features/inventory/presentation/widgets/category_filter_bar.dart';
import 'package:stocka/features/inventory/presentation/widgets/stock_item_card.dart';

/// Responsive inventory listing with editorial header, search, chips, and Hero cards.
class InventoryPage extends StatelessWidget {
  const InventoryPage({
    super.key,
    required this.controller,
    required this.currencySymbol,
    required this.onAddItem,
    required this.onOpenItem,
  });

  final InventoryController controller;
  final String currencySymbol;
  final VoidCallback onAddItem;
  final ValueChanged<StockItem> onOpenItem;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.isLoading && controller.allItems.isEmpty) {
          return const AppLoadingIndicator(message: 'Loading inventory...');
        }

        if (controller.errorMessage != null && controller.allItems.isEmpty) {
          return AppErrorView(
            message: controller.errorMessage!,
            onRetry: controller.loadItems,
          );
        }

        final items = controller.filteredItems;
        final hPad = context.horizontalPadding;
        final columns = context.inventoryColumns;

        return RefreshIndicator(
          onRefresh: controller.loadItems,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  hPad,
                  AppConstants.spaceMD,
                  hPad,
                  AppConstants.spaceSM,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedEntrance(
                        child: ScreenHeaderBanner(
                          imageAsset: AppAssets.inventoryBanner,
                          badgeLabel: 'CATALOG',
                          badgeIcon: Icons.inventory_2_rounded,
                          title: 'Curated Stock',
                          subtitle:
                              '${controller.totalSkus} SKUs · ${controller.totalUnits} total units ready to track.',
                          height: 148,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceMD),
                      AppSearchBar(
                        hintText: AppStrings.searchHint,
                        initialValue: controller.searchQuery,
                        onChanged: controller.setSearchQuery,
                      ),
                      const SizedBox(height: AppConstants.spaceSM),
                      CategoryFilterBar(
                        categories: controller.categories,
                        selectedCategory: controller.selectedCategory,
                        onSelected: controller.setCategory,
                      ),
                      const SizedBox(height: AppConstants.spaceSM),
                      Text(
                        '${items.length} ${items.length == 1 ? 'item' : 'items'} shown',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              if (items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppEmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: AppStrings.emptyInventoryTitle,
                    message: AppStrings.emptyInventoryMessage,
                    actionLabel: AppStrings.addNewItem,
                    onAction: onAddItem,
                  ),
                )
              else if (columns == 1)
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    hPad,
                    AppConstants.spaceXS,
                    hPad,
                    104,
                  ),
                  sliver: SliverList.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppConstants.spaceSM),
                    itemBuilder: (context, index) => AnimatedEntrance(
                      delay: Duration(milliseconds: (index * 45).clamp(0, 260)),
                      child: _buildCard(context, items[index]),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    hPad,
                    AppConstants.spaceXS,
                    hPad,
                    104,
                  ),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: AppConstants.spaceSM,
                      mainAxisSpacing: AppConstants.spaceSM,
                      mainAxisExtent: 184,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildCard(context, items[index]),
                      childCount: items.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCard(BuildContext context, StockItem item) {
    return StockItemCard(
      item: item,
      currencySymbol: currencySymbol,
      onTap: () => onOpenItem(item),
      onIncrement: () => _handleAdjust(context, item.id, 1),
      onDecrement: () => _handleAdjust(context, item.id, -1),
    );
  }

  Future<void> _handleAdjust(
    BuildContext context,
    String id,
    int delta,
  ) async {
    final error = await controller.adjustQuantity(id, delta);
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    }
  }
}
