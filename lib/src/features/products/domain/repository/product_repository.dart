import 'package:auth_app_clean_architecture/src/features/products/domain/entities/product.dart';
import 'package:dartz/dartz.dart';
import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getAllProducts();
  Future<Either<Failure, Unit>> addProduct(Product product);
  Future<Either<Failure, Unit>> deleteProduct(int productId);
}
