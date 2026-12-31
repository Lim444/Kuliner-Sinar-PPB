import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../data/restaurant.dart';
import '../services/favorites.dart';
import '../theme/app_theme.dart';
import '../widgets/menu_list.dart';
import '../widgets/photo_box.dart';
import '../widgets/pill_button.dart';
import '../widgets/promo_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.favorites});
  final Favorites favorites;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PhotoBox(asset: Restaurant.banner, label: 'Nasi goreng Sinar dan ayam bakar madu'),
        const SizedBox(height: 15),
        const Text('Best Seller', style: Styles.section),
        const SizedBox(height: 13),
        MenuList(
          items: menuItems.where((item) => item.bestSeller),
          favorites: favorites,
        ),
        const Text('Video promosi', style: Styles.section),
        const SizedBox(height: 13),
        Container(
          constraints: const BoxConstraints(minHeight: 130),
          decoration: BoxDecoration(
            color: Palette.cream,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: PillButton(
            icon: Icons.play_arrow,
            label: 'Putar video',
            fullWidth: false,
            background: Palette.ink,
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => const PromoDialog(),
            ),
          ),
        ),
      ],
    );
  }
}
