import 'package:flutter_template/core/errors/failures.dart';
import 'package:flutter_template/features/products/domain/entities/product_entity.dart';
import 'package:flutter_template/features/products/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call() async {
    return await repository.getProducts();
  }
}
