import 'package:stocka/core/error/failures.dart';
import 'package:stocka/core/usecases/usecase.dart';
import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/domain/repositories/stock_repository.dart';

class UpdateStockItem implements UseCase<StockItem, StockItem> {
  const UpdateStockItem(this._repository);

  final StockRepository _repository;

  @override
  Future<Result<StockItem>> call(StockItem item) async {
    if (item.name.trim().isEmpty) {
      return const FailureResult(ValidationFailure('Product name is required.'));
    }
    if (item.sku.trim().isEmpty) {
      return const FailureResult(ValidationFailure('SKU code is required.'));
    }
    if (item.quantity < 0) {
      return const FailureResult(
        ValidationFailure('Quantity cannot be negative.'),
      );
    }
    if (item.unitPrice < 0) {
      return const FailureResult(
        ValidationFailure('Unit price cannot be negative.'),
      );
    }
    return _repository.updateStockItem(item);
  }
}
