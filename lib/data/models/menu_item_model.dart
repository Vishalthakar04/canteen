class MenuItem {
  final String? imageUrl;
  final String name;
  final String description;
  final double rating;
  final int prepTime;
  final String price;
  final String category;

  const MenuItem({
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.rating,
    required this.prepTime,
    required this.price,
    required this.category,
  });
}
