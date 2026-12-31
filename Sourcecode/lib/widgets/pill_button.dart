import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.background = Palette.red,
    this.foreground = Colors.white,
    this.icon,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          minimumSize: const Size(70, 48),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          textStyle: Styles.bold.copyWith(fontFamily: 'DM Sans'),
          shape: const StadiumBorder(),
        ),
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          children: [
            if (icon != null) Icon(icon, size: 18, color: foreground),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
