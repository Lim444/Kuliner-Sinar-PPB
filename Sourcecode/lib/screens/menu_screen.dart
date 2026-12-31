import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../models/menu_item.dart';
import '../services/favorites.dart';
import '../theme/app_theme.dart';
import '../widgets/menu_list.dart';
import '../widgets/pill_button.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({
    super.key,
    required this.favorites,
    required this.category,
    required this.onChange,
  });

  final Favorites favorites;
  final MenuCategory category;
  final ValueChanged<MenuCategory> onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Menu', style: Styles.title),
        const SizedBox(height: 14),
        Row(
          children: [
            for (final value in MenuCategory.values) ...[
              if (value != MenuCategory.values.first) const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  selected: category == value,
                  child: PillButton(
                    label: value.label,
                    background: category == value ? Palette.red : Palette.neutral,
                    foreground: category == value ? Colors.white : Palette.ink,
                    onPressed: () => onChange(value),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 14),
        MenuList(
          items: menuItems.where((item) => item.category == category),
          favorites: favorites,
        ),
      ],
    );
  }
}
