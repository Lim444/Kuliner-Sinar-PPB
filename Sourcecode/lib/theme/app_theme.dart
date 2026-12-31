import 'package:flutter/material.dart';

abstract final class Palette {
  static const yellow = Color(0xFFFFC21C);
  static const red = Color(0xFFB42B18);
  static const ink = Color(0xFF201D17);
  static const muted = Color(0xFF69675F);
  static const cream = Color(0xFFFCEAB2);
  static const neutral = Color(0xFFF3F0E8);
}

abstract final class Styles {
  static const large = TextStyle(fontSize: 35, height: 1.22, fontWeight: FontWeight.w700);
  static const title = TextStyle(fontSize: 29, height: 1.23, fontWeight: FontWeight.w700);
  static const section = TextStyle(fontSize: 20, height: 1.24, fontWeight: FontWeight.w700);
  static const bold = TextStyle(fontSize: 16, height: 1.25, fontWeight: FontWeight.w700);
  static const label = TextStyle(fontSize: 14, height: 1.3, fontWeight: FontWeight.w700);
  static const note = TextStyle(fontSize: 13, height: 1.35, color: Palette.muted);
  static const price = TextStyle(fontSize: 15, height: 1.25, fontWeight: FontWeight.w700, color: Palette.red);
}

ThemeData appTheme() {
  final outline = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(color: Color(0xFF88877F)),
  );
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'DM Sans',
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: Palette.red).copyWith(
      primary: Palette.red,
      surface: Colors.white,
      onSurface: Palette.ink,
      error: Palette.red,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: outline,
      enabledBorder: outline,
      focusedBorder: outline.copyWith(
        borderSide: const BorderSide(color: Palette.red, width: 1.6),
      ),
      hintStyle: const TextStyle(color: Color(0xFF80807B), fontSize: 16),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(textStyle: Styles.bold.copyWith(fontFamily: 'DM Sans')),
    ),
  );
}
