import 'package:flutter/foundation.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/usecases/usecase.dart';
import 'package:stocka/features/inventory/domain/entities/stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/add_stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/delete_stock_item.dart';
import 'package:stocka/features/inventory/domain/usecases/get_stock_items.dart';
import 'package:stocka/features/inventory/domain/usecases/update_stock_item.dart';

/// Presentation state controller coordinating inventory use cases and filters.
class InventoryController extends ChangeNotifier {
  InventoryController({
    required this._getStockItems,
    required this._addStockItem,
    required this._updateStockItem,
    required this._deleteStockItem,
  });

  final GetStockItems _getStockItems;
  final AddStockItem _addStockItem;
  final UpdateStockItem _updateStockItem;
  final DeleteStockItem _deleteStockItem;

  List<StockItem> _items = const [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = AppStrings.allCategories;

  List<StockItem> get allItems => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    final unique = <String>{for (final item in _items) item.category}
      ..removeWhere((category) => category.trim().isEmpty);
    final sorted = unique.toList()..sort();
    return [AppStrings.allCategories, ...sorted];
  }

  List<StockItem> get filteredItems {
    final query = _searchQuery.trim().toLowerCase();
    return _items.where((item) {
      final matchesCategory =
          _selectedCategory == AppStrings.allCategories ||
              item.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.sku.toLowerCase().contains(query) ||
          item.supplier.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList(growable: false);
  }

  int get totalSkus => _items.length;

  int get totalUnits =>
      _items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalInventoryValue =>
      _items.fold<double>(0, (sum, item) => sum + item.totalValue);

  List<StockItem> get attentionItems => _items
      .where((item) => item.status != StockStatus.inStock)
      .toList(growable: false);

  int get outOfStockCount =>
      _items.where((item) => item.status == StockStatus.outOfStock).length;

  Future<void> loadItems() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _getStockItems(const NoParams());
    result.fold(
      onSuccess: (items) {
        _items = items;
        _errorMessage = null;
      },
      onFailure: (failure) {
        _errorMessage = failure.message;
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  Future<String?> createItem(StockItem item) async {
    final result = await _addStockItem(item);
    return result.fold(
      onSuccess: (created) {
        _items = [created, ..._items];
        notifyListeners();
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  Future<String?> editItem(StockItem item) async {
    final result = await _updateStockItem(item);
    return result.fold(
      onSuccess: (updated) {
        _items = [
          for (final existing in _items)
            if (existing.id == updated.id) updated else existing,
        ];
        notifyListeners();
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  Future<String?> adjustQuantity(String id, int delta) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return 'Stock item not found.';
    final current = _items[index];
    final nextQuantity = (current.quantity + delta).clamp(0, 999999);
    if (nextQuantity == current.quantity) return null;
    return editItem(
      current.copyWith(
        quantity: nextQuantity,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<String?> removeItem(String id) async {
    final result = await _deleteStockItem(id);
    return result.fold(
      onSuccess: (_) {
        _items = _items.where((item) => item.id != id).toList(growable: false);
        notifyListeners();
        return null;
      },
      onFailure: (failure) => failure.message,
    );
  }

  StockItem? findById(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
