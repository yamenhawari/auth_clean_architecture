import 'package:auth_app_clean_architecture/src/features/auth/data/data%20sources/auth_remote_data_source.dart';
import 'package:auth_app_clean_architecture/src/features/auth/data/repository/user_repository_impl.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/repository/user_repository.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/use%20cases/sign_in_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/use%20cases/sign_out_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/use%20cases/sign_up_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/bloc/cubit/auth_cubit.dart';
import 'package:auth_app_clean_architecture/src/features/products/data/datasource/product_remote_data_source.dart';
import 'package:auth_app_clean_architecture/src/features/products/data/repository/product_remote_data_source_impl.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/repository/product_repository.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/usecases/add_product_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/usecases/delete_product_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/products/domain/usecases/get_all_products_use_case.dart';
import 'package:auth_app_clean_architecture/src/features/products/presentation/cubit/product_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // 🔐 Auth Cubit
  sl.registerFactory(
    () => AuthCubit(
      signInUseCase: sl(),
      signUpUseCase: sl(),
      signOutUseCase: sl(),
    ),
  );

  // 🛒 Product Cubit
  sl.registerFactory(
    () => ProductCubit(
      getAllProductsUseCase: sl(),
      addProductUseCase: sl(),
      deleteProductUseCase: sl(),
    ),
  );

  // 🔐 Auth Use Cases
  sl.registerLazySingleton(() => SignInUseCase(repository: sl()));
  sl.registerLazySingleton(() => SignUpUseCase(repository: sl()));
  sl.registerLazySingleton(() => SignOutUseCase(repository: sl()));

  // 🛒 Product Use Cases
  sl.registerLazySingleton(() => GetAllProductsUseCase(sl()));
  sl.registerLazySingleton(() => AddProductUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl()));

  // 🔐 Auth Repository
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(authRemoteDataSource: sl()),
  );

  // 🛒 Product Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  // 🔐 Auth Data Source
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  // 🛒 Product Data Source
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(),
  );
}
