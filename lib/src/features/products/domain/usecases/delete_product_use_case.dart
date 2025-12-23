import 'package:auth_app_clean_architecture/src/features/products/domain/repository/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:auth_app_clean_architecture/src/core/errors/failures.dart';

class DeleteProductUseCase {
  final ProductRepository repository;

  DeleteProductUseCase(this.repository);

  Future<Either<Failure, Unit>> call(int productId) {
    return repository.deleteProduct(productId);
  }
}
