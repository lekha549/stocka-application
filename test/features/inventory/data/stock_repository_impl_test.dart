import 'package:flutter_test/flutter_test.dart';
import 'package:stocka/core/error/failures.dart';
import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/data/datasources/stock_local_datasource.dart';
import 'package:stocka/features/inventory/data/repositories/stock_repository_impl.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

void main() {
  late InMemoryStockLocalDataSource dataSource;
  late StockRepositoryImpl repository;

  StockItem sampleItem({
    String id = 'test-1',
    String sku = 'STK-TEST-01',
    int quantity = 12,
  }) =>
      StockItem(
        id: id,
        name: 'Test Item',
        sku: sku,
        category: 'Hardware',
        quantity: quantity,
        unitPrice: 500,
        lowStockThreshold: 5,
        supplier: 'Acme Supply',
        updatedAt: DateTime(2026, 12, 30),
      );

  setUp(() {
    dataSource = InMemoryStockLocalDataSource(initialItems: const []);
    repository = StockRepositoryImpl(dataSource);
  });

  test('supports insert, fetch, update, and delete', () async {
    final added = await repository.addStockItem(sampleItem());
    expect(added.isSuccess, isTrue);

    final listAfterAdd = await repository.getStockItems();
    expect(listAfterAdd, isA<Success<List<StockItem>>>());
    expect((listAfterAdd as Success<List<StockItem>>).value.length, 1);

    final updated = await repository.updateStockItem(
      sampleItem(quantity: 3),
    );
    expect(updated.isSuccess, isTrue);
    expect((updated as Success<StockItem>).value.status, StockStatus.lowStock);

    final deleted = await repository.deleteStockItem('test-1');
    expect(deleted.isSuccess, isTrue);

    final listAfterDelete = await repository.getStockItems();
    expect((listAfterDelete as Success<List<StockItem>>).value, isEmpty);
  });

  test('rejects duplicate SKU with ValidationFailure', () async {
    await repository.addStockItem(sampleItem(id: 'a', sku: 'DUP-1'));
    final duplicate =
        await repository.addStockItem(sampleItem(id: 'b', sku: 'dup-1'));

    expect(duplicate, isA<FailureResult<StockItem>>());
    expect(
      (duplicate as FailureResult<StockItem>).failure,
      isA<ValidationFailure>(),
    );
  });
}
