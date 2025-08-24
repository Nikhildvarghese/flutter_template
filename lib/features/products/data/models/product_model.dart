import 'package:flutter_template/features/products/domain/entities/product_entity.dart';
import 'package:hive/hive.dart';

part 'product_model.g.dart';

@HiveType(typeId: 1) // must be unique across the app
class ProductModel extends ProductEntity {
  @HiveField(0)
  @override
  final int id;

  @HiveField(1)
  @override
  final String title;

  @HiveField(2)
  @override
  final String description;

  @HiveField(3)
  @override
  final double price;

  @HiveField(4)
  @override
  final List<String> images;

  @HiveField(5)
  @override
  final ProductCategory category;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.images,
    required this.category,
  }) : super(
          id: id,
          title: title,
          description: description,
          price: price,
          images: images,
          category: category,
        );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      images: List<String>.from(json['images']),
      category: ProductCategory(
        id: json['category']['id'],
        name: json['category']['name'],
        image: json['category']['image'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'images': images,
      'category': {
        'id': category.id,
        'name': category.name,
        'image': category.image,
      },
    };
  }
}
