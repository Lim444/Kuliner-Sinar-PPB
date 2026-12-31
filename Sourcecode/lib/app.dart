import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/restaurant.dart';
import 'screens/auth_screen.dart';
import 'screens/main_screen.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';
import 'services/favorites.dart';
import 'theme/app_theme.dart';

class KulinerSinarApp extends StatefulWidget {
  const KulinerSinarApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  State<KulinerSinarApp> createState() => _KulinerSinarAppState();
}

class _KulinerSinarAppState extends State<KulinerSinarApp> {
  bool _showSplash = true;
  Favorites? _favorites;

  void _enter(String? email) {
    setState(() => _favorites = Favorites(widget.prefs, email));
  }

  void _logout() {
    _favorites?.dispose();
    setState(() => _favorites = null);
  }

  @override
  void dispose() {
    _favorites?.dispose();
    super.dispose();
  }

  Widget _currentScreen() {
    if (_showSplash) {
      return SplashScreen(onFinish: () => setState(() => _showSplash = false));
    }
    if (_favorites == null) {
      return AuthScreen(auth: AuthService(widget.prefs), onLogin: _enter);
    }
    return MainScreen(favorites: _favorites!, onLogout: _logout);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Restaurant.name,
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      home: _currentScreen(),
    );
  }
}
