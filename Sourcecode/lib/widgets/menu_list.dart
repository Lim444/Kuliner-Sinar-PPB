import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../screens/detail_screen.dart';
import '../services/favorites.dart';
import '../theme/app_theme.dart';
import 'favorite_button.dart';
import 'photo_box.dart';

class MenuList extends StatelessWidget {
  const MenuList({super.key, required this.items, required this.favorites});
  final Iterable<MenuItem> items;
  final Favorites favorites;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => DetailScreen(item: item, favorites: favorites),
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 76,
                          child: PhotoBox(
                            asset: item.photo,
                            label: item.name,
                            radius: 14,
                            aspectRatio: 1,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.name, style: Styles.bold),
                              const SizedBox(height: 2),
                              Text(item.subtitle, style: Styles.note),
                              const SizedBox(height: 1),
                              Text(item.priceLabel, style: Styles.price),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                FavoriteButton(favorites: favorites, id: item.id),
              ],
            ),
          ),
      ],
    );
  }
}
