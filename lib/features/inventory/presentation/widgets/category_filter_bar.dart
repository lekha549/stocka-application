import 'package:material_ui/material_ui.dart';
import 'package:stocka/core/constants/app_constants.dart';

/// Horizontally scrollable category filter chips for inventory browsing.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < categories.length; i++) ...[
            if (i > 0) const SizedBox(width: AppConstants.spaceXS),
            ChoiceChip(
              label: Text(categories[i]),
              selected: categories[i] == selectedCategory,
              onSelected: (_) => onSelected(categories[i]),
            ),
          ],
        ],
      ),
    );
  }
}
