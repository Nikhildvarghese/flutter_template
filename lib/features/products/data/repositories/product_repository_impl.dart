import 'package:flutter_template/core/errors/exceptions.dart';
import 'package:flutter_template/core/errors/failures.dart';
import 'package:flutter_template/core/network/network_info.dart';
import 'package:flutter_template/features/products/data/datasources/product_remote_data_source.dart';
import 'package:flutter_template/features/products/data/datasources/product_local_data_source.dart';
import 'package:flutter_template/features/products/domain/entities/product_entity.dart';
import 'package:flutter_template/features/products/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    if (await networkInfo.isConnected) {
      try {
        // ✅ Remote fetch
        final products = await remoteDataSource.getProducts();

        // ✅ Cache locally
        await localDataSource.cacheProducts(products);

        return Right(products);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        // ✅ Fallback to cache
        final cachedProducts = await localDataSource.getLastProducts();
        if (cachedProducts.isNotEmpty) {
          return Right(cachedProducts);
        } else {
          return Left(CacheFailure('No cached products found'));
        }
      } on CacheException {
        return Left(CacheFailure('Failed to load cached products'));
      }
    }
  }
}
