import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/di/service_locator.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/responsive_scaffold.dart';
import 'package:stocka/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/presentation/pages/add_edit_item_page.dart';
import 'package:stocka/features/inventory/presentation/pages/inventory_page.dart';
import 'package:stocka/features/inventory/presentation/pages/item_detail_page.dart';
import 'package:stocka/features/settings/presentation/pages/settings_page.dart';

/// Root adaptive shell coordinating Stocka's primary tabs and modal routes.
class StockaHomeShell extends StatefulWidget {
  const StockaHomeShell({super.key, required this.dependencies});

  final AppDependencies dependencies;

  @override
  State<StockaHomeShell> createState() => _StockaHomeShellState();
}

class _StockaHomeShellState extends State<StockaHomeShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    AppNavDestination(
      label: AppStrings.navDashboard,
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard_rounded,
    ),
    AppNavDestination(
      label: AppStrings.navInventory,
      icon: Icons.inventory_2_outlined,
      selectedIcon: Icons.inventory_2_rounded,
    ),
    AppNavDestination(
      label: AppStrings.navSettings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  void _openAddItem() {
    final settings = widget.dependencies.settingsController;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AddEditItemPage(
          controller: widget.dependencies.inventoryController,
          currencySymbol: settings.currencySymbol,
          defaultThreshold: settings.defaultLowStockThreshold,
        ),
      ),
    );
  }

  void _openItemDetail(StockItem item) {
    final settings = widget.dependencies.settingsController;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ItemDetailPage(
          itemId: item.id,
          controller: widget.dependencies.inventoryController,
          currencySymbol: settings.currencySymbol,
          defaultThreshold: settings.defaultLowStockThreshold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final inventory = widget.dependencies.inventoryController;
    final settings = widget.dependencies.settingsController;
    final title = _destinations[_selectedIndex].label;
    final isExpanded = context.isExpanded;

    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final pages = [
          DashboardPage(
            controller: inventory,
            currencySymbol: settings.currencySymbol,
            onAddItem: _openAddItem,
            onOpenInventory: () => setState(() => _selectedIndex = 1),
            onOpenItem: _openItemDetail,
          ),
          InventoryPage(
            controller: inventory,
            currencySymbol: settings.currencySymbol,
            onAddItem: _openAddItem,
            onOpenItem: _openItemDetail,
          ),
          SettingsPage(settingsController: settings),
        ];

        return ResponsiveScaffold(
          currentIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: _destinations,
          appBar: AppBar(
            title: Text(
              _selectedIndex == 0 ? AppStrings.appName : title,
            ),
            actions: [
              if (_selectedIndex == 1)
                IconButton(
                  tooltip: AppStrings.addNewItem,
                  onPressed: _openAddItem,
                  icon: const Icon(Icons.add_rounded),
                ),
            ],
          ),
          leadingHeader: isExpanded
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.warehouse_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      AppStrings.appName,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                )
              : Icon(
                  Icons.warehouse_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
          floatingActionButton: _selectedIndex == 1
              ? FloatingActionButton.extended(
                  onPressed: _openAddItem,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text(AppStrings.addNewItem),
                )
              : null,
          body: IndexedStack(
            index: _selectedIndex,
            children: pages,
          ),
        );
      },
    );
  }
}
