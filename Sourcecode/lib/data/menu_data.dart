import '../models/menu_item.dart';

// Pertahankan ID ketika mengganti nama agar daftar favorit tetap cocok.
// Harga dalam rupiah. Setiap gambar disertakan dalam folder assets/media/.
const menuItems = [
  MenuItem(
    id: 'nasi-goreng',
    price: 22000,
    photo: 'assets/media/nasi-goreng.webp',
    name: 'Nasi goreng Sinar',
    category: MenuCategory.food,
    subtitle: 'Telur, ayam, acar',
    description: 'Nasi goreng khas Sinar dengan telur, potongan ayam, dan acar.',
    bestSeller: true,
  ),
  MenuItem(
    id: 'ayam-bakar',
    price: 28000,
    photo: 'assets/media/ayam-bakar.webp',
    name: 'Ayam bakar madu',
    category: MenuCategory.food,
    subtitle: 'Sambal dan lalapan',
    description: 'Ayam bakar berbumbu madu, disajikan dengan nasi, sambal, dan lalapan.',
    bestSeller: true,
  ),
  MenuItem(
    id: 'mie-goreng',
    price: 20000,
    photo: 'assets/media/mie-goreng.webp',
    name: 'Mie goreng',
    category: MenuCategory.food,
    subtitle: 'Sayur dan bakso',
    description: 'Mie goreng dengan sayuran segar dan irisan bakso.',
  ),
  MenuItem(
    id: 'soto',
    price: 18000,
    photo: 'assets/media/soto.webp',
    name: 'Soto ayam',
    category: MenuCategory.food,
    subtitle: 'Kuah kuning hangat',
    description: 'Suwiran ayam dan soun dalam kuah kuning hangat.',
  ),
  MenuItem(
    id: 'sate',
    price: 25000,
    photo: 'assets/media/sate.webp',
    name: 'Sate ayam',
    category: MenuCategory.food,
    subtitle: 'Bumbu kacang',
    description: 'Sate ayam bakar dengan bumbu kacang dan kecap manis.',
  ),
  MenuItem(
    id: 'es-teh',
    price: 6000,
    photo: 'assets/media/es-teh.webp',
    name: 'Es teh manis',
    category: MenuCategory.drink,
    subtitle: 'Segar, gelas besar',
    description: 'Teh manis dingin dengan es batu, disajikan dalam gelas besar.',
  ),
  MenuItem(
    id: 'es-jeruk',
    price: 10000,
    photo: 'assets/media/es-jeruk.webp',
    name: 'Es jeruk',
    category: MenuCategory.drink,
    subtitle: 'Jeruk peras segar',
    description: 'Perasan jeruk dengan es batu dan sedikit gula.',
  ),
  MenuItem(
    id: 'air-mineral',
    price: 5000,
    photo: 'assets/media/air-mineral.webp',
    name: 'Air mineral',
    category: MenuCategory.drink,
    subtitle: 'Botol 600 ml',
    description: 'Air mineral dalam kemasan botol 600 ml.',
  ),
];

List<MenuItem> searchMenu(String query) {
  final keyword = query.trim().toLowerCase();
  return menuItems.where((item) {
    return item.name.toLowerCase().contains(keyword);
  }).toList();
}
