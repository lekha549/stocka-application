import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/utils/responsive.dart';

/// Builds different widgets depending on the active Material 3 window size class.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.compact,
    this.medium,
    this.expanded,
  });

  final WidgetBuilder compact;
  final WidgetBuilder? medium;
  final WidgetBuilder? expanded;

  @override
  Widget build(BuildContext context) {
    return switch (context.windowSizeClass) {
      WindowSizeClass.compact => compact(context),
      WindowSizeClass.medium => (medium ?? compact)(context),
      WindowSizeClass.expanded => (expanded ?? medium ?? compact)(context),
    };
  }
}
