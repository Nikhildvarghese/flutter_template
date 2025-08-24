import 'package:hive/hive.dart';

part 'product_entity.g.dart';

@HiveType(typeId: 2) // different from ProductModel's typeId
class ProductCategory {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String image;

  ProductCategory({
    required this.id,
    required this.name,
    required this.image,
  });
}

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
