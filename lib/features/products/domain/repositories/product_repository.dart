import 'package:flutter_template/core/errors/failures.dart';
import 'package:flutter_template/features/products/domain/entities/product_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getProducts();
}
