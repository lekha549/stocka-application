import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/theme/app_colors.dart';

/// Rounded Material 3 surface card with subtle warm shadow and tactile press feedback.
class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppConstants.spaceMD),
    this.onTap,
    this.color,
    this.borderColor,
    this.borderRadius = AppConstants.radiusLG,
    this.elevated = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;
  final bool elevated;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.onTap == null || _pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(widget.borderRadius);
    final effectiveBorder = widget.borderColor ??
        theme.dividerTheme.color ??
        theme.colorScheme.outlineVariant;

    return AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: AppConstants.fastAnimation,
      curve: Curves.easeOutCubic,
      child: AnimatedContainer(
        duration: AppConstants.fastAnimation,
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: widget.elevated
              ? [
                  BoxShadow(
                    color:
                        isDark ? AppColors.darkShadow : AppColors.lightShadow,
                    blurRadius: _pressed ? 8 : 16,
                    offset: Offset(0, _pressed ? 2 : 6),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: widget.color ?? theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: effectiveBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: widget.onTap != null
              ? InkWell(
                  onTap: widget.onTap,
                  onHighlightChanged: _setPressed,
                  borderRadius: radius,
                  child: Padding(padding: widget.padding, child: widget.child),
                )
              : Padding(padding: widget.padding, child: widget.child),
        ),
      ),
    );
  }
}
