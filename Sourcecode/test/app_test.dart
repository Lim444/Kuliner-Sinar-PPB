import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kuliner_sinar/app.dart';

Future<void> openApp(WidgetTester tester, {double width = 390}) async {
  tester.view.physicalSize = Size(width, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(KulinerSinarApp(prefs: prefs));
  expect(find.text('Nikmati cita rasa, temukan sinarnya'), findsOneWidget);
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

Future<void> tapLabel(WidgetTester tester, String label) async {
  final target = find.text(label).last;
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Formulir daftar menolak konfirmasi sandi yang berbeda', (tester) async {
    await openApp(tester);
    await tapLabel(tester, 'Belum punya akun? Daftar');
    expect(find.text('Buat akun'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Nama');
    await tester.enterText(fields.at(1), 'nama@example.com');
    await tester.enterText(fields.at(2), 'contoh123');
    await tester.enterText(fields.at(3), 'berbeda123');
    await tapLabel(tester, 'Daftar');
    expect(find.text('Kata sandi berbeda.'), findsOneWidget);
    await tapLabel(tester, 'Sudah punya akun? Masuk');
    expect(find.text('Masuk sebagai tamu'), findsOneWidget);
  });

  testWidgets('Tamu mencari, membuka detail, menyimpan, menghapus, lalu keluar',
      (tester) async {
    await openApp(tester);
    await tapLabel(tester, 'Masuk sebagai tamu');
    expect(find.text('Best Seller'), findsOneWidget);
    expect(find.text('Rp 28.000'), findsOneWidget);
    await tapLabel(tester, 'Cari');
    await tester.enterText(find.byType(TextFormField), 'ayam');
    await tester.pumpAndSettle();
    expect(find.text('3 hasil untuk “ayam”'), findsOneWidget);
    expect(find.text('Rp 28.000'), findsOneWidget);
    await tapLabel(tester, 'Ayam bakar madu');
    expect(find.text('Best Seller · Makanan'), findsOneWidget);
    expect(find.text('Rp 28.000'), findsOneWidget);
    await tapLabel(tester, 'Tambah ke Favorite');
    expect(find.text('Hapus dari Favorite'), findsOneWidget);
    await tapLabel(tester, 'Kembali');
    await tapLabel(tester, 'Favorite');
    expect(find.text('Ayam bakar madu'), findsOneWidget);
    expect(find.text('Rp 28.000'), findsOneWidget);
    await tester.tap(find.byTooltip('Hapus dari Favorite'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Belum ada favorit'), findsOneWidget);
    await tapLabel(tester, 'Tentang');
    expect(find.textContaining('Jl. Kenanga Senja'), findsOneWidget);
    expect(find.textContaining('halo@kulinersinar.example'), findsOneWidget);
    await tapLabel(tester, 'Keluar akun');
    expect(find.text('Masuk sebagai tamu'), findsOneWidget);
  });

  testWidgets('Kategori makanan dan minuman di layar sempit', (tester) async {
    await openApp(tester, width: 320);
    await tapLabel(tester, 'Masuk sebagai tamu');
    await tapLabel(tester, 'Menu');
    expect(find.text('Sate ayam'), findsOneWidget);
    await tapLabel(tester, 'Minuman');
    expect(find.text('Es teh manis'), findsOneWidget);
    expect(find.text('Sate ayam'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
