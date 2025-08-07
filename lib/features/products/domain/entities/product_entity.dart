class ProductEntity {
  final int id;
  final String title;
  final String description;
  final double price;
  final List<String> images;
  final ProductCategory category;

  ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.images,
    required this.category,
  });
}

class ProductCategory {
  final int id;
  final String name;
  final String image;

  ProductCategory({
    required this.id,
    required this.name,
    required this.image,
  });
}
