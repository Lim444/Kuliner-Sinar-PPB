# Kuliner Sinar

Aplikasi Flutter dan Dart untuk menjelajahi menu makanan dan minuman. Tampilan mengikuti sembilan mockup dengan warna kuning dan merah, ikon matahari, serta huruf DM Sans yang sudah disertakan.

## Menjalankan aplikasi

Ekstrak ZIP. Buka folder **kuliner_sinar** yang berisi `pubspec.yaml` di VS Code atau Android Studio. Buka terminal di folder tersebut. Gunakan Flutter stable dengan Dart 3.5 atau lebih baru. Koneksi internet diperlukan untuk mengunduh dependensi pertama kali.

### Coba di Chrome

Folder web sudah tersedia. Gunakan port yang sama setiap kali menjalankan aplikasi agar data lokal dapat dibaca kembali oleh browser.

```sh
flutter pub get
flutter run -d chrome --web-port=7357
```

### Android

Siapkan Android SDK dan nyalakan satu emulator atau sambungkan ponsel dengan USB debugging. Folder platform seluler dibuat satu kali oleh Flutter agar sesuai dengan SDK di komputer Anda. Jalankan perintah berikut dari dalam folder proyek, termasuk tanda titik di akhir perintah kedua.

```sh
flutter doctor
flutter create --platforms=android --empty .
flutter pub get
flutter run
```

Jika ada beberapa perangkat, pilih Android dari daftar. Untuk membuat APK uji, jalankan `flutter build apk --debug`. Hasilnya ada di `build/app/outputs/flutter-apk/app-debug.apk`.

### iOS

Di macOS dengan Xcode dan lingkungan pengembangan Flutter untuk iOS, jalankan `flutter create --platforms=ios --empty .`, lalu `flutter pub get` dan `flutter run`. Pilih simulator atau perangkat iOS yang tersedia.

## Coba alur utama

1. Tunggu layar pembuka selama dua detik. Tekan **Masuk sebagai tamu** untuk langsung mencoba aplikasi.
2. Di **Beranda**, tekan **Putar video** atau ketuk nama salah satu menu terlaris.
3. Di detail, tekan **Tambah ke Favorite**, lalu **Kembali**. Buka tab **Favorite** untuk melihat pilihan tadi. Tekan ikon hati untuk menghapusnya.
4. Buka **Menu** dan pilih **Minuman**. Tekan **Cari**, lalu ketik `ayam`. Pencarian mencakup semua kategori berdasarkan nama. Ketiga nama yang cocok adalah Ayam bakar madu, Soto ayam, dan Sate ayam. Ketuk × untuk menghapus kata kunci, lalu × lagi untuk menutup pencarian.
5. Buka **Tentang** dan tekan **Keluar akun**. Tekan **Belum punya akun? Daftar**, isi nama, email, dan kata sandi minimal delapan karakter. Setelah pendaftaran berhasil, masuk dengan email dan kata sandi tersebut.

## Panduan membaca kode

Mulailah dari `lib/main.dart`, lalu buka `lib/app.dart` untuk mengikuti alur layar pembuka, masuk, dan halaman utama. Perubahan tab ditangani di `main_screen.dart`. Halaman detail memakai Navigator agar tombol kembali mengembalikan pengguna ke daftar sebelumnya.

| Lokasi | Isi atau tanggung jawab |
| --- | --- |
| `lib/main.dart` | Inisialisasi penyimpanan dan aplikasi |
| `lib/app.dart` | Tema, layar awal, sesi pengguna, dan keluar |
| `lib/screens/splash_screen.dart` | Logo dan slogan |
| `lib/screens/auth_screen.dart` | Tampilan Masuk dan Buat akun berbagi formulir |
| `lib/screens/main_screen.dart` | Header, navigasi, dan status pencarian |
| `lib/screens/home_screen.dart` | Banner, Best Seller, dan video |
| `lib/screens/menu_screen.dart` | Filter Makanan dan Minuman |
| `lib/screens/search_screen.dart` | Kolom cari, jumlah hasil, dan kondisi kosong |
| `lib/screens/detail_screen.dart` | Foto besar, harga, deskripsi, dan favorit |
| `lib/screens/favorites_screen.dart` | Daftar menu tersimpan |
| `lib/screens/about_screen.dart` | Profil, alamat, jam operasional, kontak, dan keluar |
| `lib/data/` | Katalog dan informasi usaha yang bisa diganti |
| `lib/models/menu_item.dart` | Struktur satu menu, kategori, dan format rupiah |
| `lib/services/` | Akun lokal dan penyimpanan favorit per pengguna |
| `lib/widgets/` | Tombol, formulir, ikon, daftar, foto, navigasi, dan pemutar video |
| `lib/theme/app_theme.dart` | Palet warna, ukuran huruf, dan gaya formulir |
| `assets/media/` | Video contoh dan tempat menambahkan foto |
| `assets/fonts/` | Font DM Sans dan lisensi OFL |
| `test/` | Pengujian data, akun, dan interaksi layar |

## Mengganti isi aplikasi

**Menu dan harga.** Buka `lib/data/menu_data.dart`. Isi properti `price` dengan angka rupiah tanpa titik. Harga kosong ditampilkan sebagai **Rp [harga]**. Simpan foto di `assets/media/` dan isi `photo` dengan jalur yang sama persis. Contoh berikut dapat menggantikan entri Ayam bakar madu yang sudah ada setelah gambar ditambahkan.

```dart
MenuItem(
  id: 'ayam-bakar',
  name: 'Ayam bakar madu',
  category: MenuCategory.food,
  subtitle: 'Sambal dan lalapan',
  description: 'Ayam bakar berbumbu madu, disajikan dengan nasi, sambal, dan lalapan.',
  price: 25000,
  photo: 'assets/media/ayam.webp',
  bestSeller: true,
),
```

Untuk menambahkan minuman, buat entri dengan ID unik dan gunakan `MenuCategory.drink`. ID menjadi kunci favorit. Pertahankan ID lama saat mengubah nama. Menu Es jeruk dan Air mineral adalah contoh tambahan. Deskripsi yang belum ada pada mockup juga diisi dengan contoh.

**Profil dan foto.** Ubah `lib/data/restaurant.dart`. Ganti `profile`, `address`, `hours`, dan `contact` dengan informasi usaha. Ubah nilai `banner` dan `venue` dari `null` menjadi jalur foto. Selama foto belum tersedia, aplikasi menampilkan kotak kuning muda seperti mockup.

**Video.** Ganti `assets/media/promo.mp4` dengan video sendiri atau ubah jalur pada `Restaurant.promo`. Video contoh berdurasi 12 detik tanpa audio. Pemutaran dimulai dalam keadaan bisu. Ketuk ikon pengeras suara untuk mengaktifkan audio jika video pengganti memiliki suara. Setelah menambahkan aset baru, hentikan dan jalankan kembali aplikasi.

## Penyimpanan lokal

Aplikasi ini ditujukan untuk demonstrasi. Setiap kali aplikasi dibuka, pengguna masuk kembali. Data akun dan favorit hanya disimpan di perangkat atau profil browser yang digunakan. Tamu memiliki satu daftar favorit tersendiri yang digunakan bersama oleh sesi tamu di perangkat tersebut. Daftar favorit awal kosong. Menghapus data aplikasi atau data situs akan menghapus akun dan favorit.

Nama dan email disimpan secara lokal menggunakan SharedPreferences. Kata sandi diproses dengan PBKDF2-HMAC-SHA256 dan salt acak. Aplikasi menyimpan hasil perhitungan dan salt. Gunakan data uji. Untuk layanan publik, siapkan autentikasi di server, pengelolaan sesi, dan pemulihan akun.

## Pemeriksaan

```sh
flutter analyze
flutter test
```

Tes memeriksa ID, pencarian, format rupiah, validasi, pemisahan favorit, pendaftaran dan masuk, konfirmasi sandi, navigasi tamu, serta kategori pada layar sempit. Sesuaikan ekspektasi tes jika contoh katalog diubah. Coba pemutaran video secara langsung pada perangkat tujuan.

Opsional, jika isi folder proyek ditempatkan di akar repositori GitHub, alur **Uji Flutter dan buat APK** di tab **Actions** dapat dijalankan secara manual. Alur ini membuat folder Android, menjalankan analisis dan tes, lalu menyiapkan APK debug sebagai artefak jika semua tahap berhasil.
