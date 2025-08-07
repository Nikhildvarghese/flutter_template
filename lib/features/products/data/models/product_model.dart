import 'package:flutter_template/features/products/domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  ProductModel({
    required int id,
    required String title,
    required String description,
    required double price,
    required List<String> images,
    required ProductCategory category,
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
      price: json['price'].toDouble(),
      images: List<String>.from(json['images']),
      category: ProductCategory(
        id: json['category']['id'],
        name: json['category']['name'],
        image: json['category']['image'],
      ),
    );
  }
}
