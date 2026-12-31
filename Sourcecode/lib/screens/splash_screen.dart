import 'dart:async';

import 'package:flutter/material.dart';

import '../data/restaurant.dart';
import '../theme/app_theme.dart';
import '../widgets/brand.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.onFinish});
  final VoidCallback onFinish;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), widget.onFinish);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.yellow,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 62, 16, 12),
            child: Column(
              children: [
                const SunMark(size: 58),
                const SizedBox(height: 35),
                Text(Restaurant.name, style: Styles.large.copyWith(fontSize: 37), textAlign: TextAlign.center),
                const SizedBox(height: 10),
                const Text(Restaurant.tagline, textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
