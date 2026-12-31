import 'package:flutter/material.dart';

import '../services/favorites.dart';
import '../theme/app_theme.dart';
import 'pill_button.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.favorites,
    required this.id,
    this.expanded = false,
  });

  final Favorites favorites;
  final String id;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favorites,
      builder: (context, _) {
        final active = favorites.contains(id);
        final label = active ? 'Hapus dari Favorite' : 'Tambah ke Favorite';
        final icon = active ? Icons.favorite : Icons.favorite_border;

        Future<void> toggle() async {
          final saved = await favorites.toggle(id);
          if (!saved && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Perubahan hanya tersimpan selama sesi ini.')),
            );
          }
        }

        if (expanded) {
          return PillButton(label: label, icon: icon, onPressed: toggle);
        }
        return IconButton(
          tooltip: label,
          onPressed: toggle,
          color: Palette.red,
          icon: Icon(icon, size: 21),
        );
      },
    );
  }
}
