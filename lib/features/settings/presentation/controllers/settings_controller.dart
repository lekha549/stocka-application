import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';

/// Holds lightweight app-wide user preferences.
class SettingsController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  String _currencySymbol = AppConstants.defaultCurrencySymbol;
  int _defaultLowStockThreshold = AppConstants.defaultLowStockThreshold;

  static const List<String> supportedCurrencies = ['₹', r'$', '€', '£'];

  ThemeMode get themeMode => _themeMode;
  String get currencySymbol => _currencySymbol;
  int get defaultLowStockThreshold => _defaultLowStockThreshold;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setCurrencySymbol(String symbol) {
    if (_currencySymbol == symbol) return;
    _currencySymbol = symbol;
    notifyListeners();
  }

  void setDefaultLowStockThreshold(int threshold) {
    final clamped = threshold.clamp(1, 100);
    if (_defaultLowStockThreshold == clamped) return;
    _defaultLowStockThreshold = clamped;
    notifyListeners();
  }
}
