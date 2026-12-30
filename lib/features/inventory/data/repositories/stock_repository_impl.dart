import 'package:stocka/core/error/exceptions.dart';
import 'package:stocka/core/error/failures.dart';
import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/data/datasources/stock_local_datasource.dart';
import 'package:stocka/features/inventory/data/models/stock_item_model.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/domain/repositories/stock_repository.dart';

class StockRepositoryImpl implements StockRepository {
  const StockRepositoryImpl(this._localDataSource);

  final StockLocalDataSource _localDataSource;

  @override
  Future<Result<List<StockItem>>> getStockItems() async {
    try {
      final items = await _localDataSource.fetchAll();
      return Success(items);
    } on AppException catch (error) {
      return FailureResult(_mapException(error));
    } catch (_) {
      return const FailureResult(CacheFailure('Failed to load stock items.'));
    }
  }

  @override
  Future<Result<StockItem>> addStockItem(StockItem item) async {
    try {
      final created = await _localDataSource.insert(
        StockItemModel.fromEntity(item),
      );
      return Success(created);
    } on AppException catch (error) {
      return FailureResult(_mapException(error));
    } catch (_) {
      return const FailureResult(CacheFailure('Failed to save stock item.'));
    }
  }

  @override
  Future<Result<StockItem>> updateStockItem(StockItem item) async {
    try {
      final updated = await _localDataSource.update(
        StockItemModel.fromEntity(item),
      );
      return Success(updated);
    } on AppException catch (error) {
      return FailureResult(_mapException(error));
    } catch (_) {
      return const FailureResult(CacheFailure('Failed to update stock item.'));
    }
  }

  @override
  Future<Result<void>> deleteStockItem(String id) async {
    try {
      await _localDataSource.delete(id);
      return const Success(null);
    } on AppException catch (error) {
      return FailureResult(_mapException(error));
    } catch (_) {
      return const FailureResult(CacheFailure('Failed to delete stock item.'));
    }
  }

  Failure _mapException(AppException exception) => switch (exception) {
        CacheException(:final message) => CacheFailure(message),
        NotFoundException(:final message) => NotFoundFailure(message),
        ValidationException(:final message) => ValidationFailure(message),
      };
}
