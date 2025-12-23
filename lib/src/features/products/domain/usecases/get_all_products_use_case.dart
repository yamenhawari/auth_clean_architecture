import 'package:auth_app_clean_architecture/src/features/products/domain/entities/product.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/repository/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';

class GetAllProductsUseCase {
  final ProductRepository repository;

  GetAllProductsUseCase(this.repository);

  Future<Either<Failure, List<Product>>> call() {
    return repository.getAllProducts();
  }
}
