import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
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

/// Root adaptive shell coordinating Stocka's tabs with smooth animated transitions.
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
      icon: Icons.space_dashboard_outlined,
      selectedIcon: Icons.space_dashboard_rounded,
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
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final Widget activePage = switch (_selectedIndex) {
          0 => DashboardPage(
              key: const ValueKey('tab-dashboard'),
              controller: inventory,
              currencySymbol: settings.currencySymbol,
              onAddItem: _openAddItem,
              onOpenInventory: () => setState(() => _selectedIndex = 1),
              onOpenItem: _openItemDetail,
            ),
          1 => InventoryPage(
              key: const ValueKey('tab-inventory'),
              controller: inventory,
              currencySymbol: settings.currencySymbol,
              onAddItem: _openAddItem,
              onOpenItem: _openItemDetail,
            ),
          _ => SettingsPage(
              key: const ValueKey('tab-settings'),
              settingsController: settings,
            ),
        };

        return ResponsiveScaffold(
          currentIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: _destinations,
          appBar: AppBar(
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_selectedIndex == 0) ...[
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.warehouse_rounded,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Text(_selectedIndex == 0 ? AppStrings.appName : title),
              ],
            ),
            actions: [
              if (_selectedIndex == 1)
                IconButton(
                  tooltip: AppStrings.addNewItem,
                  onPressed: _openAddItem,
                  icon: const Icon(Icons.add_circle_outline_rounded),
                ),
            ],
          ),
          leadingHeader: isExpanded
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.warehouse_rounded,
                        color: colorScheme.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      AppStrings.appName,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                )
              : Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.warehouse_rounded,
                    color: colorScheme.primary,
                    size: 20,
                  ),
                ),
          floatingActionButton: _selectedIndex == 1
              ? FloatingActionButton.extended(
                  onPressed: _openAddItem,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text(AppStrings.addNewItem),
                )
              : null,
          body: AnimatedSwitcher(
            duration: AppConstants.mediumAnimation,
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.02),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: activePage,
          ),
        );
      },
    );
  }
}
