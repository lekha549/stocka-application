import 'package:stocka/core/error/exceptions.dart';
import 'package:stocka/features/inventory/data/models/stock_item_model.dart';

/// Local persistence contract for stock items.
/// Swap [InMemoryStockLocalDataSource] with SQLite/Drift/Hive in future sprints.
abstract interface class StockLocalDataSource {
  Future<List<StockItemModel>> fetchAll();
  Future<StockItemModel> insert(StockItemModel item);
  Future<StockItemModel> update(StockItemModel item);
  Future<void> delete(String id);
}

class InMemoryStockLocalDataSource implements StockLocalDataSource {
  InMemoryStockLocalDataSource({List<StockItemModel>? initialItems})
      : _items = List<StockItemModel>.from(initialItems ?? _seedItems());

  final List<StockItemModel> _items;

  @override
  Future<List<StockItemModel>> fetchAll() async {
    return List<StockItemModel>.unmodifiable(_items);
  }

  @override
  Future<StockItemModel> insert(StockItemModel item) async {
    final duplicateSku = _items.any(
      (existing) => existing.sku.toLowerCase() == item.sku.toLowerCase(),
    );
    if (duplicateSku) {
      throw ValidationException('SKU "${item.sku}" already exists.');
    }
    _items.insert(0, item);
    return item;
  }

  @override
  Future<StockItemModel> update(StockItemModel item) async {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index == -1) {
      throw NotFoundException('Stock item "${item.id}" was not found.');
    }
    final duplicateSku = _items.any(
      (existing) =>
          existing.id != item.id &&
          existing.sku.toLowerCase() == item.sku.toLowerCase(),
    );
    if (duplicateSku) {
      throw ValidationException('SKU "${item.sku}" is used by another item.');
    }
    _items[index] = item;
    return item;
  }

  @override
  Future<void> delete(String id) async {
    final index = _items.indexWhere((existing) => existing.id == id);
    if (index == -1) {
      throw NotFoundException('Stock item "$id" was not found.');
    }
    _items.removeAt(index);
  }

  static List<StockItemModel> _seedItems() {
    final now = DateTime.now();
    return [
      StockItemModel(
        id: 'sku-001',
        name: 'Wireless Barcode Scanner',
        sku: 'STK-EL-101',
        category: 'Electronics',
        quantity: 28,
        unitPrice: 2450,
        lowStockThreshold: 10,
        supplier: 'Apex Tech Supplies',
        updatedAt: now.subtract(const Duration(hours: 2)),
        notes: 'Bluetooth 5.0 handheld scanner with USB charging dock.',
      ),
      StockItemModel(
        id: 'sku-002',
        name: 'Thermal Label Rolls (80mm)',
        sku: 'STK-PK-204',
        category: 'Packaging',
        quantity: 6,
        unitPrice: 185,
        lowStockThreshold: 15,
        supplier: 'PrimePack India',
        updatedAt: now.subtract(const Duration(hours: 5)),
        notes: 'Direct thermal BPA-free rolls, 50m per roll.',
      ),
      StockItemModel(
        id: 'sku-003',
        name: 'Corrugated Shipping Boxes (M)',
        sku: 'STK-PK-219',
        category: 'Packaging',
        quantity: 140,
        unitPrice: 48,
        lowStockThreshold: 40,
        supplier: 'PrimePack India',
        updatedAt: now.subtract(const Duration(days: 1)),
        notes: '5-ply double wall kraft boxes (30 x 25 x 20 cm).',
      ),
      StockItemModel(
        id: 'sku-004',
        name: 'Ergonomic Packing Tape Dispenser',
        sku: 'STK-HW-305',
        category: 'Hardware',
        quantity: 0,
        unitPrice: 420,
        lowStockThreshold: 8,
        supplier: 'Nova Industrial',
        updatedAt: now.subtract(const Duration(days: 2)),
        notes: 'Steel frame dispenser compatible with 2-inch rolls.',
      ),
      StockItemModel(
        id: 'sku-005',
        name: 'A4 Recycled Copier Paper',
        sku: 'STK-OF-412',
        category: 'Office',
        quantity: 42,
        unitPrice: 310,
        lowStockThreshold: 12,
        supplier: 'GreenLeaf Stationers',
        updatedAt: now.subtract(const Duration(days: 1, hours: 4)),
        notes: '80 GSM ream (500 sheets) for invoices and manifests.',
      ),
      StockItemModel(
        id: 'sku-006',
        name: 'USB-C Dock Hub (7-in-1)',
        sku: 'STK-EL-118',
        category: 'Electronics',
        quantity: 7,
        unitPrice: 1899,
        lowStockThreshold: 10,
        supplier: 'Apex Tech Supplies',
        updatedAt: now.subtract(const Duration(hours: 9)),
        notes: 'Aluminum enclosure with HDMI, USB 3.0, and SD reader.',
      ),
    ];
  }
}
