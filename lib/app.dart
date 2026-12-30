import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/di/service_locator.dart';
import 'package:stocka/core/routing/app_router.dart';
import 'package:stocka/core/theme/app_theme.dart';

/// Root Material 3 application widget for Stocka with smooth theme transitions.
class StockaApp extends StatefulWidget {
  const StockaApp({super.key, this.dependencies});

  final AppDependencies? dependencies;

  @override
  State<StockaApp> createState() => _StockaAppState();
}

class _StockaAppState extends State<StockaApp> {
  late final AppDependencies _dependencies;
  late final bool _ownsDependencies;

  @override
  void initState() {
    super.initState();
    _ownsDependencies = widget.dependencies == null;
    _dependencies = widget.dependencies ?? AppDependencies.create();
    _dependencies.inventoryController.loadItems();
  }

  @override
  void dispose() {
    if (_ownsDependencies) {
      _dependencies.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _dependencies.settingsController,
      builder: (context, _) {
        return MaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _dependencies.settingsController.themeMode,
          themeAnimationDuration: AppConstants.mediumAnimation,
          themeAnimationCurve: Curves.easeInOutCubic,
          home: StockaHomeShell(dependencies: _dependencies),
        );
      },
    );
  }
}
