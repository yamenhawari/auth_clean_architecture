import 'package:auth_app_clean_architecture/src/features/auth/presentation/bloc/cubit/auth_cubit.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/pages/login_page.dart';
import 'package:auth_app_clean_architecture/src/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'
    show BlocProvider, MultiBlocProvider;
import 'injection_container.dart' as di;

void main() {
  di.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) => AuthCubit(
                signInUseCase: di.sl(),
                signUpUseCase: di.sl(),
                signOutUseCase: di.sl(),
              ),
        ),
        BlocProvider(
          create:
              (context) => ProductCubit(
                getAllProductsUseCase: di.sl(),
                addProductUseCase: di.sl(),
                deleteProductUseCase: di.sl(),
              )..fetchProducts(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      home: const LoginPage(),
    );
  }
}
