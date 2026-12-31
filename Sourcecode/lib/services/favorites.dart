import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Favorites extends ChangeNotifier {
  Favorites(this._prefs, String? email)
      : _key = 'favorites.v1.${email ?? "guest"}' {
    _ids = (_prefs.getStringList(_key) ?? <String>[]).toSet();
  }

  final SharedPreferences _prefs;
  final String _key;
  late final Set<String> _ids;

  bool contains(String id) => _ids.contains(id);

  Future<bool> toggle(String id) async {
    final selected = _ids.add(id);
    if (!selected) _ids.remove(id);
    notifyListeners();
    try {
      return await _prefs.setStringList(_key, _ids.toList());
    } catch (_) {
      // Favorit tetap tersedia dalam sesi ini saat penyimpanan perangkat gagal.
      return false;
    }
  }
}
