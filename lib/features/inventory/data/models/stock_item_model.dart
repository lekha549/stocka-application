import 'package:stocka/features/inventory/domain/entities/stock_item.dart';

/// Data transfer model with JSON mapping for [StockItem].
class StockItemModel extends StockItem {
  const StockItemModel({
    required super.id,
    required super.name,
    required super.sku,
    required super.category,
    required super.quantity,
    required super.unitPrice,
    required super.lowStockThreshold,
    required super.supplier,
    required super.updatedAt,
    super.notes,
  });

  factory StockItemModel.fromEntity(StockItem item) {
    return StockItemModel(
      id: item.id,
      name: item.name,
      sku: item.sku,
      category: item.category,
      quantity: item.quantity,
      unitPrice: item.unitPrice,
      lowStockThreshold: item.lowStockThreshold,
      supplier: item.supplier,
      updatedAt: item.updatedAt,
      notes: item.notes,
    );
  }

  factory StockItemModel.fromJson(Map<String, dynamic> json) {
    return StockItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      sku: json['sku'] as String,
      category: json['category'] as String,
      quantity: json['quantity'] as int,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      lowStockThreshold: json['lowStockThreshold'] as int,
      supplier: json['supplier'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      notes: (json['notes'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'sku': sku,
        'category': category,
        'quantity': quantity,
        'unitPrice': unitPrice,
        'lowStockThreshold': lowStockThreshold,
        'supplier': supplier,
        'updatedAt': updatedAt.toIso8601String(),
        'notes': notes,
      };
}
