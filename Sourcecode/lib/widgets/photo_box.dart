import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PhotoBox extends StatelessWidget {
  const PhotoBox({
    super.key,
    required this.asset,
    required this.label,
    this.radius = 16,
    this.aspectRatio = 350 / 180,
  });

  final String asset;
  final String label;
  final double radius;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          semanticLabel: label,
          errorBuilder: (context, error, stack) => const ColoredBox(
            color: Palette.cream,
            child: Center(
              child: Icon(Icons.restaurant, color: Palette.red),
            ),
          ),
        ),
      ),
    );
  }
}
