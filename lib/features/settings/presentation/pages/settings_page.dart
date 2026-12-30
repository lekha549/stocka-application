import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';
import 'package:stocka/core/constants/app_strings.dart';
import 'package:stocka/core/utils/responsive.dart';
import 'package:stocka/core/widgets/app_card.dart';
import 'package:stocka/core/widgets/app_section_header.dart';
import 'package:stocka/features/settings/presentation/controllers/settings_controller.dart';

/// App preferences screen for theme mode, currency, and default alert threshold.
class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.settingsController,
  });

  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hPad = context.horizontalPadding;

    return ListenableBuilder(
      listenable: settingsController,
      builder: (context, _) {
        return ListView(
          padding: EdgeInsets.fromLTRB(
            hPad,
            AppConstants.spaceMD,
            hPad,
            AppConstants.spaceXL,
          ),
          children: [
            const AppSectionHeader(title: AppStrings.appearanceSection),
            const SizedBox(height: AppConstants.spaceXS),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.themeModeTitle,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppConstants.spaceSM),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text(AppStrings.themeSystem),
                          icon: Icon(Icons.brightness_auto_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text(AppStrings.themeLight),
                          icon: Icon(Icons.light_mode_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text(AppStrings.themeDark),
                          icon: Icon(Icons.dark_mode_outlined),
                        ),
                      ],
                      selected: {settingsController.themeMode},
                      onSelectionChanged: (selection) =>
                          settingsController.setThemeMode(selection.first),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spaceLG),
            const AppSectionHeader(title: AppStrings.preferencesSection),
            const SizedBox(height: AppConstants.spaceXS),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.currencyTitle,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppConstants.spaceXS),
                  Wrap(
                    spacing: AppConstants.spaceXS,
                    children: [
                      for (final symbol
                          in SettingsController.supportedCurrencies)
                        ChoiceChip(
                          label: Text(symbol),
                          selected:
                              settingsController.currencySymbol == symbol,
                          onSelected: (_) =>
                              settingsController.setCurrencySymbol(symbol),
                        ),
                    ],
                  ),
                  const Divider(height: AppConstants.spaceLG),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.lowStockThresholdTitle,
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              'Used when adding new products',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${settingsController.defaultLowStockThreshold} units',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: settingsController.defaultLowStockThreshold
                        .toDouble(),
                    min: 1,
                    max: 50,
                    divisions: 49,
                    label: '${settingsController.defaultLowStockThreshold}',
                    onChanged: (value) => settingsController
                        .setDefaultLowStockThreshold(value.round()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spaceLG),
            const AppSectionHeader(title: AppStrings.aboutSection),
            const SizedBox(height: AppConstants.spaceXS),
            AppCard(
              child: Column(
                children: [
                  _InfoRow(
                    label: 'Application',
                    value: '${AppConstants.appName} v${AppConstants.appVersion}',
                  ),
                  const Divider(height: 24),
                  const _InfoRow(
                    label: AppStrings.architectureLabel,
                    value: AppStrings.architectureValue,
                  ),
                  const Divider(height: 24),
                  const _InfoRow(
                    label: 'Design System',
                    value: 'Material 3 Responsive UI',
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
        Flexible(
          child: Text(
            value,
            style: theme.textTheme.titleSmall,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
