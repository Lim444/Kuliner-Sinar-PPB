enum MenuCategory {
  food('Makanan'),
  drink('Minuman');

  const MenuCategory(this.label);
  final String label;
}

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.subtitle,
    required this.description,
    required this.price,
    required this.photo,
    this.bestSeller = false,
  });

  final String id;
  final String name;
  final MenuCategory category;
  final String subtitle;
  final String description;
  final int price;
  final String photo;
  final bool bestSeller;

  String get priceLabel {
    final digits = price.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (match) => '${match[1]}.',
    );
    return 'Rp $digits';
  }
}
