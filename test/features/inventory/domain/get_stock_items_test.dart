import 'package:flutter_test/flutter_test.dart';
import 'package:stocka/core/error/failures.dart';
import 'package:stocka/core/usecases/usecase.dart';
import 'package:stocka/core/utils/result.dart';
import 'package:stocka/features/inventory/data/datasources/stock_local_datasource.dart';
import 'package:stocka/features/inventory/data/repositories/stock_repository_impl.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/add_stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/get_stock_items.dart';

void main() {
  test('GetStockItems returns seeded items', () async {
    final repository = StockRepositoryImpl(InMemoryStockLocalDataSource());
    final useCase = GetStockItems(repository);

    final result = await useCase(const NoParams());
    expect(result, isA<Success<List<StockItem>>>());
    expect((result as Success<List<StockItem>>).value, isNotEmpty);
  });

  test('AddStockItem validates empty name and negative quantity', () async {
    final repository = StockRepositoryImpl(
      InMemoryStockLocalDataSource(initialItems: const []),
    );
    final useCase = AddStockItem(repository);

    final badName = await useCase(
      StockItem(
        id: '1',
        name: '   ',
        sku: 'SKU-1',
        category: 'Office',
        quantity: 5,
        unitPrice: 100,
        lowStockThreshold: 2,
        supplier: 'Supplier',
        updatedAt: DateTime(2026, 12, 30),
      ),
    );
    expect((badName as FailureResult<StockItem>).failure, isA<ValidationFailure>());

    final badQty = await useCase(
      StockItem(
        id: '2',
        name: 'Paper',
        sku: 'SKU-2',
        category: 'Office',
        quantity: -1,
        unitPrice: 100,
        lowStockThreshold: 2,
        supplier: 'Supplier',
        updatedAt: DateTime(2026, 12, 30),
      ),
    );
    expect((badQty as FailureResult<StockItem>).failure, isA<ValidationFailure>());
  });
}
