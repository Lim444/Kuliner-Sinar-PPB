import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../services/favorites.dart';
import '../theme/app_theme.dart';
import '../widgets/menu_list.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.favorites});
  final Favorites favorites;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favorites,
      builder: (context, _) {
        final items = menuItems.where((item) => favorites.contains(item.id));
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Favorite', style: Styles.title),
            const SizedBox(height: 14),
            if (items.isEmpty)
              const Text('Belum ada favorit. Ketuk ikon hati pada menu pilihanmu.',
                  style: Styles.note)
            else ...[
              MenuList(items: items, favorites: favorites),
              const Text('Ketuk hati untuk menghapus dari daftar.', style: Styles.note),
            ],
          ],
        );
      },
    );
  }
}
