class MenuItemModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final double rating;
  final bool isFavorite;

  MenuItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    this.rating = 4.5,
    this.isFavorite = false,
  });
}
