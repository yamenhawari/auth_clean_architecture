import 'package:auth_app_clean_architecture/src/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/bloc/cubit/auth_cubit.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/pages/login_page.dart';

class AllProductsPage extends StatelessWidget {
  final User user;
  const AllProductsPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,
        title: Text(
          'Welcome, ${user.username}',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthCubit>().signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductError) {
            return Center(child: Text(state.message));
          } else if (state is ProductLoaded) {
            final products = state.products;
            if (products.isEmpty) {
              return Center(child: Text("No products to see now :)"));
            } else {
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    child: ListTile(
                      title: Text(product.name),
                      subtitle: Text(product.description),
                      trailing:
                          user.role == 'admin'
                              ? IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  context.read<ProductCubit>().deleteProduct(
                                    product.id,
                                  );
                                },
                              )
                              : null,
                    ),
                  );
                },
              );
            }
          } else {
            return const Text("wtdfff");
          }
        },
      ),
      floatingActionButton:
          user.role == 'admin'
              ? FloatingActionButton(
                onPressed: () {
                  // TODO: Navigate to AddProductForm
                },
                child: const Icon(Icons.add),
              )
              : null,
    );
  }
}
