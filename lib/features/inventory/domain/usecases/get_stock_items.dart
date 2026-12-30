import 'package:stocka/core/usecases/usecase.dart';
import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/domain/repositories/stock_repository.dart';

class GetStockItems implements UseCase<List<StockItem>, NoParams> {
  const GetStockItems(this._repository);

  final StockRepository _repository;

  @override
  Future<Result<List<StockItem>>> call(NoParams params) {
    return _repository.getStockItems();
  }
}
