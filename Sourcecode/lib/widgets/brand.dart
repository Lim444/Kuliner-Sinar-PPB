import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/restaurant.dart';
import '../theme/app_theme.dart';

class SunMark extends StatelessWidget {
  const SunMark({super.key, this.size = 16});
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: const _SunPainter());
  }
}

class _SunPainter extends CustomPainter {
  const _SunPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    final pen = Paint()
      ..color = Palette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.1, side * 0.047);
    canvas.translate(side / 2, side / 2);
    canvas.drawCircle(Offset.zero, side * .295, pen);
    for (var i = 0; i < 8; i++) {
      canvas.drawLine(Offset(0, side * .3), Offset(0, side * .49), pen);
      canvas.rotate(math.pi / 4);
    }
  }

  @override
  bool shouldRepaint(_SunPainter oldDelegate) => false;
}

class Brand extends StatelessWidget {
  const Brand({super.key, this.small = false});
  final bool small;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SunMark(size: small ? 13 : 14),
          const SizedBox(width: 7),
          Text(Restaurant.name, style: Styles.section.copyWith(fontSize: small ? 18 : 20)),
        ],
      ),
    );
  }
}
