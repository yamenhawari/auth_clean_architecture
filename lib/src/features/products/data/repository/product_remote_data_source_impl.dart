import 'package:auth_app_clean_architecture/src/features/products/data/datasource/product_remote_data_source.dart';
import 'package:auth_app_clean_architecture/src/features/products/data/model/product_model.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/entities/product.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/repository/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';
import 'package:auth_app_clean_architecture/src/core/errors/exeptions.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Product>>> getAllProducts() async {
    try {
      final products = await remoteDataSource.getAllProducts();
      return Right(products);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addProduct(Product product) async {
    try {
      final model = ProductModel(
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        stockQuantity: product.stockQuantity,
        category: product.category,
        images: product.images,
      );
      await remoteDataSource.addProduct(model);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProduct(int productId) async {
    try {
      await remoteDataSource.deleteProduct(productId);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
