import 'package:flutter/material.dart';

import '../data/menu_data.dart';
import '../services/favorites.dart';
import '../theme/app_theme.dart';
import '../widgets/labeled_field.dart';
import '../widgets/menu_list.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.favorites,
    required this.focusNode,
    required this.onClose,
  });

  final Favorites favorites;
  final FocusNode focusNode;
  final VoidCallback onClose;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _controller.text.trim();
    final items = searchMenu(query);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabeledField(
          label: 'Cari menu',
          hint: 'Ketik nama menu',
          focusNode: widget.focusNode,
          controller: _controller,
          action: TextInputAction.search,
          onChanged: (_) => setState(() {}),
          trailing: IconButton(
            tooltip: query.isEmpty ? 'Tutup pencarian' : 'Hapus pencarian',
            icon: const Icon(Icons.close),
            onPressed: () {
              if (query.isEmpty) {
                widget.onClose();
                return;
              }
              setState(_controller.clear);
              widget.focusNode.requestFocus();
            },
          ),
        ),
        const SizedBox(height: 15),
        Text(
          query.isEmpty ? 'Semua menu' : '${items.length} hasil untuk “$query”',
          style: Styles.note,
        ),
        const SizedBox(height: 13),
        if (items.isEmpty)
          const Text('Menu tidak ditemukan. Coba kata lain.')
        else
          MenuList(items: items, favorites: widget.favorites),
      ],
    );
  }
}
