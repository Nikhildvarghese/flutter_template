import 'package:hive/hive.dart';
import 'package:flutter_template/features/products/data/models/product_model.dart';

abstract class ProductLocalDataSource {
  Future<void> cacheProducts(List<ProductModel> products);
  Future<List<ProductModel>> getLastProducts();
  Future<void> clearProducts();
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final Box<ProductModel> productBox;

  ProductLocalDataSourceImpl(this.productBox);

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    await productBox.clear();
    // Store with product.id as key
    for (var product in products) {
      await productBox.put(product.id, product);
    }
  }

  @override
  Future<List<ProductModel>> getLastProducts() async {
    return productBox.values.toList();
  }

  @override
  Future<void> clearProducts() async {
    await productBox.clear();
  }
}
