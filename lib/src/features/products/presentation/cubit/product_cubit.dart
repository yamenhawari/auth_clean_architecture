import 'package:auth_app_clean_architecture/src/core/messages/failure_messages.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/entities/product.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/usecases/add_product_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/usecases/delete_product_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/usecases/get_all_products_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final GetAllProductsUseCase getAllProductsUseCase;
  final AddProductUseCase addProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  ProductCubit({
    required this.getAllProductsUseCase,
    required this.addProductUseCase,
    required this.deleteProductUseCase,
  }) : super(ProductInitial());

  Future<void> fetchProducts() async {
    emit(ProductLoading());
    final result = await getAllProductsUseCase();
    result.fold(
      (failure) =>
          emit(ProductError(message: FailureMessages.loadProductsFailure)),
      (products) => emit(ProductLoaded(products: products)),
    );
  }

  Future<void> addProduct(Product product) async {
    emit(ProductLoading());
    final result = await addProductUseCase(product);
    result.fold(
      (failure) =>
          emit(ProductError(message: FailureMessages.addProductFailure)),
      (_) => fetchProducts(), // Refresh list after adding
    );
  }

  Future<void> deleteProduct(int productId) async {
    emit(ProductLoading());
    final result = await deleteProductUseCase(productId);
    result.fold(
      (failure) =>
          emit(ProductError(message: FailureMessages.deleteProductFailure)),
      (_) => fetchProducts(), // Refresh list after deletion
    );
  }
}
