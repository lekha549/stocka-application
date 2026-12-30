import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

/// Domain repository contract for managing stock items.
abstract interface class StockRepository {
  Future<Result<List<StockItem>>> getStockItems();
  Future<Result<StockItem>> addStockItem(StockItem item);
  Future<Result<StockItem>> updateStockItem(StockItem item);
  Future<Result<void>> deleteStockItem(String id);
}
