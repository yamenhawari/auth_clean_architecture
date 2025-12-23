import 'package:auth_app_clean_architecture/src/features/auth/presentation/pages/sign_up_page.dart';
import 'package:auth_app_clean_architecture/src/features/products/presentation/pages/all_products_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/bloc/cubit/auth_cubit.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/widgets/my_text_field.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/widgets/my_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.red,
                  child: const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text(
                        "Welcome To Our App\nLet's Get Started!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: _LoginForm(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final _emailFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_emailFormKey.currentState!.validate() &&
        _passwordFormKey.currentState!.validate()) {
      context.read<AuthCubit>().signIn(
        _emailController.text,
        _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.of(context).pushAndRemoveUntil(
            DialogRoute(
              context: context,
              builder: (context) => AllProductsPage(user: state.user),
            ),
            (route) => false,
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Form(
            key: _emailFormKey,
            child: MyTextField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email cannot be empty';
                }
                if (!value.contains('@') || !value.contains('.')) {
                  return 'Enter a valid email';
                }
                return null;
              },
              label: 'Email',
              isPassword: false,
              controller: _emailController,
            ),
          ),
          const SizedBox(height: 16),
          Form(
            key: _passwordFormKey,
            child: MyTextField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Password cannot be empty';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
              label: 'Password',
              isPassword: true,
              controller: _passwordController,
            ),
          ),
          const SizedBox(height: 24),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              final isLoading = state is AuthLoading;
              return MyButton(
                color: Colors.red,
                onPressed: isLoading ? null : _submit,
                isLoading: isLoading,
                child: const Text("Log In"),
              );
            },
          ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 120),
            child: Row(
              children: [
                Text("Don't have an account? "),
                InkWell(
                  onTap:
                      () => Navigator.of(context).pushAndRemoveUntil(
                        DialogRoute(
                          context: context,
                          builder: (context) => SignUpPage(),
                        ),
                        (route) => false,
                      ),
                  child: Text(
                    "Create New Account ",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
