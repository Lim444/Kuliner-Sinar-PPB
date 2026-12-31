import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../services/favorites.dart';
import '../widgets/brand.dart';
import '../widgets/bottom_tabs.dart';
import '../widgets/pill_button.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key, required this.favorites, required this.onLogout});
  final Favorites favorites;
  final VoidCallback onLogout;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0;
  bool _searching = false;
  MenuCategory _category = MenuCategory.food;
  final _searchFocus = FocusNode();

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    FocusScope.of(context).unfocus();
    setState(() {
      _searching = false;
      _tab = index;
    });
  }

  void _search() {
    setState(() => _searching = true);
    _searchFocus.requestFocus();
  }

  Widget _page() {
    if (_searching) {
      return SearchScreen(
        favorites: widget.favorites,
        focusNode: _searchFocus,
        onClose: () => _selectTab(_tab),
      );
    }
    switch (_tab) {
      case 0:
        return HomeScreen(favorites: widget.favorites);
      case 1:
        return MenuScreen(
          category: _category,
          onChange: (value) => setState(() => _category = value),
          favorites: widget.favorites,
        );
      case 2:
        return FavoritesScreen(favorites: widget.favorites);
      default:
        return AboutScreen(onLogout: widget.onLogout);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<void>(
      canPop: !_searching && _tab == 0,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _selectTab(_searching ? _tab : 0);
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: SingleChildScrollView(
                key: PageStorageKey(_searching ? 'search' : 'tab-$_tab'),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Expanded(child: Brand()),
                        const SizedBox(width: 10),
                        PillButton(
                          label: 'Cari',
                          background: Palette.yellow,
                          foreground: Palette.ink,
                          fullWidth: false,
                          onPressed: _search,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _page(),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomTabs(
          selected: _searching ? 1 : _tab,
          onSelect: _selectTab,
        ),
      ),
    );
  }
}
