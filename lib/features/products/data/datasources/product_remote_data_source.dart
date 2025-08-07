import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/errors/exceptions.dart';
import 'package:flutter_template/core/network/network_client.dart';
import 'package:flutter_template/features/products/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final NetworkClient networkClient;

  ProductRemoteDataSourceImpl(this.networkClient);

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await networkClient.get(AppConstants.productsEndpoint);

      if (response.statusCode == 200) {
        return (response.data as List)
            .map((product) => ProductModel.fromJson(product))
            .toList();
      } else {
        throw ServerException('Failed to load products');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
