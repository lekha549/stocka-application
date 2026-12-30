/// Centralized asset paths for Stocka's cohesive brown & cream imagery.
abstract final class AppAssets {
  static const String dashboardHero = 'assets/images/dashboard_hero.jpg';
  static const String inventoryBanner = 'assets/images/inventory_banner.jpg';
  static const String settingsBanner = 'assets/images/settings_banner.jpg';
  static const String addItemBanner = 'assets/images/add_item_banner.jpg';

  static const String catElectronics = 'assets/images/cat_electronics.jpg';
  static const String catPackaging = 'assets/images/cat_packaging.jpg';
  static const String catHardware = inventoryBanner;
  static const String catOffice = addItemBanner;

  static String forCategory(String category) => switch (category.toLowerCase()) {
        'electronics' => catElectronics,
        'packaging' => catPackaging,
        'hardware' => catHardware,
        'office' => catOffice,
        _ => inventoryBanner,
      };
}
