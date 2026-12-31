import 'package:flutter/material.dart';

import '../data/restaurant.dart';
import '../theme/app_theme.dart';
import '../widgets/photo_box.dart';
import '../widgets/pill_button.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key, required this.onLogout});
  final VoidCallback onLogout;

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Styles.bold),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(color: Palette.muted, fontSize: 14)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PhotoBox(asset: Restaurant.venue, label: 'Warung Kuliner Sinar'),
        const SizedBox(height: 16),
        const Text('Tentang kami', style: Styles.title),
        const SizedBox(height: 12),
        const Text(Restaurant.profile, style: TextStyle(fontSize: 14)),
        _info('Lokasi', Restaurant.address),
        _info('Jam operasional', Restaurant.hours),
        _info('Kontak', Restaurant.contact),
        const SizedBox(height: 14),
        PillButton(
          label: 'Keluar akun',
          onPressed: onLogout,
          background: Palette.neutral,
          foreground: Palette.red,
        ),
      ],
    );
  }
}
