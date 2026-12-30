import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';

/// Reusable bordered Material 3 surface card with optional tap interaction.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppConstants.spaceMD),
    this.onTap,
    this.color,
    this.borderColor,
    this.borderRadius = AppConstants.radiusLG,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(borderRadius);
    final effectiveBorder =
        borderColor ?? theme.dividerTheme.color ?? theme.colorScheme.outlineVariant;

    return Material(
      color: color ?? theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: effectiveBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap != null
          ? InkWell(
              onTap: onTap,
              borderRadius: radius,
              child: Padding(padding: padding, child: child),
            )
          : Padding(padding: padding, child: child),
    );
  }
}
