/// Centralized user-facing strings used across Stocka.
abstract final class AppStrings {
  static const String appName = 'Stocka';
  static const String tagline = 'Smart inventory & stock tracking';

  // Navigation destinations
  static const String navDashboard = 'Dashboard';
  static const String navInventory = 'Inventory';
  static const String navSettings = 'Settings';

  // Dashboard
  static const String welcomeTitle = 'Stock Overview';
  static const String welcomeSubtitle =
      'Monitor inventory health, value, and restock alerts at a glance.';
  static const String totalItems = 'Total SKUs';
  static const String totalUnits = 'Total Units';
  static const String stockValue = 'Stock Value';
  static const String lowStockAlerts = 'Low Stock Alerts';
  static const String allStockHealthy = 'All items are comfortably stocked.';
  static const String quickActions = 'Quick Actions';
  static const String addNewItem = 'Add Item';
  static const String viewInventory = 'View All';
  static const String recentItems = 'Inventory Highlights';

  // Inventory
  static const String inventoryTitle = 'Inventory';
  static const String searchHint = 'Search by name, SKU, or supplier...';
  static const String allCategories = 'All';
  static const String emptyInventoryTitle = 'No stock items found';
  static const String emptyInventoryMessage =
      'Add a new product or adjust your search and category filters.';
  static const String addItemTitle = 'Add Stock Item';
  static const String editItemTitle = 'Edit Stock Item';
  static const String itemDetailsTitle = 'Item Details';
  static const String deleteConfirmTitle = 'Delete stock item?';
  static const String deleteConfirmMessage =
      'This action removes the item from your active inventory list.';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String save = 'Save Item';
  static const String update = 'Update Item';
  static const String retry = 'Retry';

  // Settings
  static const String settingsTitle = 'Settings';
  static const String appearanceSection = 'Appearance';
  static const String themeModeTitle = 'Theme Mode';
  static const String themeSystem = 'System';
  static const String themeLight = 'Light';
  static const String themeDark = 'Dark';
  static const String preferencesSection = 'Preferences';
  static const String currencyTitle = 'Currency Symbol';
  static const String lowStockThresholdTitle = 'Default Low Stock Alert';
  static const String aboutSection = 'About';
  static const String architectureLabel = 'Architecture';
  static const String architectureValue = 'Clean Architecture (Feature-First)';
}
