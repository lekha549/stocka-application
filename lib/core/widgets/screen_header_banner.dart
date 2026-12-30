import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/theme/app_colors.dart';

/// Rounded editorial header banner with a local image, espresso scrim overlay,
/// icon badge, Playfair Display title, subtitle, and optional footer actions.
class ScreenHeaderBanner extends StatelessWidget {
  const ScreenHeaderBanner({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.subtitle,
    this.badgeLabel,
    this.badgeIcon,
    this.height = 176,
    this.actions,
  });

  final String imageAsset;
  final String title;
  final String subtitle;
  final String? badgeLabel;
  final IconData? badgeIcon;
  final double height;
  final Widget? actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(AppConstants.radiusXL);

    return Container(
      constraints: BoxConstraints(minHeight: height),
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                imageAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.espresso, AppColors.darkRoast],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.roastDeepest.withValues(alpha: 0.88),
                      AppColors.darkRoast.withValues(alpha: 0.68),
                      AppColors.espresso.withValues(alpha: 0.28),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppConstants.spaceLG),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (badgeLabel != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lightSurface.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: AppColors.lightSurface.withValues(alpha: 0.30),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (badgeIcon != null) ...[
                            Icon(
                              badgeIcon,
                              size: 14,
                              color: AppColors.caramelLight,
                            ),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            badgeLabel!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.lightSurface,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.spaceSM),
                  ],
                  Text(
                    title,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      color: AppColors.lightSurface,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceXXS),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Text(
                      subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.lightSurface.withValues(alpha: 0.88),
                      ),
                    ),
                  ),
                  if (actions != null) ...[
                    const SizedBox(height: AppConstants.spaceMD),
                    actions!,
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
