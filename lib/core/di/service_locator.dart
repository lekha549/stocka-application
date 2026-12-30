import 'package:stocka/features/inventory/data/datasources/stock_local_datasource.dart';
import 'package:stocka/features/inventory/data/repositories/stock_repository_impl.dart';
import 'package:stocka/features/inventory/domain/repositories/stock_repository.dart';
import 'package:stocka/features/inventory/domain/usecases/add_stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/delete_stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/get_stock_items.dart';
import 'package:stocka/features/inventory/domain/usecases/update_stock_item.dart';
import 'package:stocka/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:stocka/features/settings/presentation/controllers/settings_controller.dart';

/// Composition root wiring Clean Architecture layers together.
class AppDependencies {
  AppDependencies({
    required this.inventoryController,
    required this.settingsController,
  });

  factory AppDependencies.create() {
    final StockLocalDataSource localDataSource = InMemoryStockLocalDataSource();
    final StockRepository stockRepository =
        StockRepositoryImpl(localDataSource);

    final inventoryController = InventoryController(
      getStockItems: GetStockItems(stockRepository),
      addStockItem: AddStockItem(stockRepository),
      updateStockItem: UpdateStockItem(stockRepository),
      deleteStockItem: DeleteStockItem(stockRepository),
    );

    return AppDependencies(
      inventoryController: inventoryController,
      settingsController: SettingsController(),
    );
  }

  final InventoryController inventoryController;
  final SettingsController settingsController;

  void dispose() {
    inventoryController.dispose();
    settingsController.dispose();
  }
}
