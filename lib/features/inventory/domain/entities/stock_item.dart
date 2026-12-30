/// Health state of a stock item derived from quantity and threshold.
enum StockStatus {
  inStock('In Stock'),
  lowStock('Low Stock'),
  outOfStock('Out of Stock');

  const StockStatus(this.label);

  final String label;
}

/// Core domain entity representing a single tracked inventory item (SKU).
class StockItem {
  const StockItem({
    required this.id,
    required this.name,
    required this.sku,
    required this.category,
    required this.quantity,
    required this.unitPrice,
    required this.lowStockThreshold,
    required this.supplier,
    required this.updatedAt,
    this.notes = '',
  });

  final String id;
  final String name;
  final String sku;
  final String category;
  final int quantity;
  final double unitPrice;
  final int lowStockThreshold;
  final String supplier;
  final DateTime updatedAt;
  final String notes;

  double get totalValue => quantity * unitPrice;

  StockStatus get status {
    if (quantity <= 0) return StockStatus.outOfStock;
    if (quantity <= lowStockThreshold) return StockStatus.lowStock;
    return StockStatus.inStock;
  }

  StockItem copyWith({
    String? id,
    String? name,
    String? sku,
    String? category,
    int? quantity,
    double? unitPrice,
    int? lowStockThreshold,
    String? supplier,
    DateTime? updatedAt,
    String? notes,
  }) {
    return StockItem(
      id: id ?? this.id,
      name: name ?? this.name,
      sku: sku ?? this.sku,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      supplier: supplier ?? this.supplier,
      updatedAt: updatedAt ?? this.updatedAt,
      notes: notes ?? this.notes,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          sku == other.sku &&
          category == other.category &&
          quantity == other.quantity &&
          unitPrice == other.unitPrice &&
          lowStockThreshold == other.lowStockThreshold &&
          supplier == other.supplier &&
          updatedAt == other.updatedAt &&
          notes == other.notes;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        sku,
        category,
        quantity,
        unitPrice,
        lowStockThreshold,
        supplier,
        updatedAt,
        notes,
      );
}
