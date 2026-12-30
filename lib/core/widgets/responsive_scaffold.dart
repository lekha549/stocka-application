import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/utils/responsive.dart';

/// Destination descriptor for [ResponsiveScaffold].
class AppNavDestination {
  const AppNavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Adaptive Material 3 navigation shell that switches between:
/// - Bottom [NavigationBar] on compact phones
/// - Compact [NavigationRail] on medium tablets
/// - Extended [NavigationRail] on expanded screens
class ResponsiveScaffold extends StatelessWidget {
  const ResponsiveScaffold({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
    this.floatingActionButton,
    this.appBar,
    this.leadingHeader,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<AppNavDestination> destinations;
  final Widget body;
  final Widget? floatingActionButton;
  final PreferredSizeWidget? appBar;
  final Widget? leadingHeader;

  @override
  Widget build(BuildContext context) {
    final sizeClass = context.windowSizeClass;
    final useRail = sizeClass != WindowSizeClass.compact;
    final isExtended = sizeClass == WindowSizeClass.expanded;

    if (!useRail) {
      return Scaffold(
        appBar: appBar,
        body: SafeArea(child: body),
        floatingActionButton: floatingActionButton,
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: onDestinationSelected,
          destinations: [
            for (final dest in destinations)
              NavigationDestination(
                icon: Icon(dest.icon),
                selectedIcon: Icon(dest.selectedIcon),
                label: dest.label,
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      body: Row(
        children: [
          NavigationRail(
            extended: isExtended,
            selectedIndex: currentIndex,
            onDestinationSelected: onDestinationSelected,
            minExtendedWidth: 220,
            leading: leadingHeader != null
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppConstants.spaceMD,
                      horizontal: AppConstants.spaceXS,
                    ),
                    child: leadingHeader,
                  )
                : null,
            destinations: [
              for (final dest in destinations)
                NavigationRailDestination(
                  icon: Icon(dest.icon),
                  selectedIcon: Icon(dest.selectedIcon),
                  label: Text(dest.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: SafeArea(
              left: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppConstants.maxContentWidth,
                  ),
                  child: body,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
