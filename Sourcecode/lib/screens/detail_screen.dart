import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../services/favorites.dart';
import '../theme/app_theme.dart';
import '../widgets/favorite_button.dart';
import '../widgets/photo_box.dart';
import '../widgets/pill_button.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.item, required this.favorites});
  final MenuItem item;
  final Favorites favorites;

  @override
  Widget build(BuildContext context) {
    final category = item.category.label;
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: PhotoBox(
                    asset: item.photo,
                    label: item.name,
                    aspectRatio: 390 / 360,
                    radius: 0,
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: Styles.title),
                        const SizedBox(height: 12),
                        Text(item.priceLabel, style: Styles.price.copyWith(fontSize: 23)),
                        const SizedBox(height: 11),
                        Text(
                          item.bestSeller ? 'Best Seller · $category' : category,
                          style: Styles.label.copyWith(color: Palette.muted),
                        ),
                        const SizedBox(height: 12),
                        Text(item.description, style: const TextStyle(fontSize: 16, height: 1.3)),
                      ],
                    ),
                  ),
                ),
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        FavoriteButton(favorites: favorites, id: item.id, expanded: true),
                        const SizedBox(height: 10),
                        PillButton(
                          label: 'Kembali',
                          background: Palette.neutral,
                          foreground: Palette.ink,
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
