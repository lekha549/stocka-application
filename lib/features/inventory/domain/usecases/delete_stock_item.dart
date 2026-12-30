import 'package:stocka/core/usecases/usecase.dart';
import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/domain/repositories/stock_repository.dart';

class DeleteStockItem implements UseCase<void, String> {
  const DeleteStockItem(this._repository);

  final StockRepository _repository;

  @override
  Future<Result<void>> call(String id) {
    return _repository.deleteStockItem(id);
  }
}
