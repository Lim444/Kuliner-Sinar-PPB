import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kuliner_sinar/data/menu_data.dart';
import 'package:kuliner_sinar/data/restaurant.dart';
import 'package:kuliner_sinar/models/menu_item.dart';
import 'package:kuliner_sinar/services/auth_service.dart';
import 'package:kuliner_sinar/services/favorites.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('ID menu unik dan pencarian hanya memeriksa nama', () {
    expect(menuItems.map((item) => item.id).toSet(), hasLength(menuItems.length));
    expect(searchMenu('  AYAM ').map((item) => item.id), ['ayam-bakar', 'soto', 'sate']);
    expect(searchMenu('telur'), isEmpty);
    expect(searchMenu(''), hasLength(menuItems.length));
  });

  test('Semua harga positif dan ilustrasi tersedia di dalam aplikasi', () async {
    final assets = {Restaurant.banner, Restaurant.venue};
    for (final item in menuItems) {
      expect(item.price, greaterThan(0));
      expect(assets.add(item.photo), isTrue, reason: item.name);
    }
    for (final path in assets) {
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: path);
    }
  });

  test('Format harga menggunakan pemisah ribuan', () {
    const item = MenuItem(
      id: 'contoh',
      name: 'Contoh',
      category: MenuCategory.food,
      subtitle: '',
      description: '',
      price: 1250000,
      photo: 'assets/media/sate.webp',
    );
    expect(item.priceLabel, 'Rp 1.250.000');
  });

  test('Validasi email dan panjang kata sandi', () {
    expect(validateEmail('nama@email.com'), isNull);
    expect(validateEmail('nama@email'), isNotNull);
    expect(validatePassword('1234567'), isNotNull);
    expect(validatePassword('        '), isNotNull);
    expect(validatePassword('12345678'), isNull);
  });

  test('Favorit tetap ada saat dibuka lagi dan terpisah dari tamu', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final user = Favorites(prefs, 'a@example.com');
    expect(await user.toggle('soto'), isTrue);
    expect(Favorites(prefs, null).contains('soto'), isFalse);
    expect(Favorites(prefs, 'a@example.com').contains('soto'), isTrue);
    expect(await user.toggle('soto'), isTrue);
    expect(Favorites(prefs, 'a@example.com').contains('soto'), isFalse);
  });

  test('Pendaftaran, email ganda, lalu masuk dengan kata sandi', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final auth = AuthService(prefs);
    const email = 'nama@example.com';
    const password = 'contoh-12345';
    expect(await auth.register('Nama', email, password), isTrue);
    expect(await auth.register('Nama', email.toUpperCase(), password), isFalse);
    expect(prefs.getString(prefs.getKeys().single), isNot(contains(password)));
    expect(await auth.login(email, 'salah-123'), isFalse);
    expect(await auth.login(email.toUpperCase(), password), isTrue);
  }, timeout: const Timeout(Duration(minutes: 3)));
}
