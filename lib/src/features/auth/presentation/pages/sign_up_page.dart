import 'package:auth_app_clean_architecture/src/features/auth/presentation/pages/login_page.dart';
import 'package:auth_app_clean_architecture/src/features/products/presentation/pages/all_products_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/bloc/cubit/auth_cubit.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/widgets/my_text_field.dart';
import 'package:auth_app_clean_architecture/src/features/auth/presentation/widgets/my_button.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;

          if (isWide) {
            // 🖥️ Laptop/Desktop layout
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
                    child: _SignupForm(),
                  ),
                ),
              ],
            );
          } else {
            // 📱 Mobile layout
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: const [
                  SizedBox(height: 48),
                  Text(
                    "Welcome To Our App\nLet's Get Started!",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32),
                  _SignupForm(),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

class _SignupForm extends StatefulWidget {
  const _SignupForm();

  @override
  State<_SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<_SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().signUp(
        _usernameController.text,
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
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyTextField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Username cannot be empty';
                }
                if (value.length > 30) {
                  return 'Username should have less characters';
                }
                return null;
              },
              label: 'Username',
              isPassword: false,
              controller: _usernameController,
            ),
            SizedBox(height: 16),
            MyTextField(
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
            const SizedBox(height: 16),
            MyTextField(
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
            const SizedBox(height: 24),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                final isLoading = state is AuthLoading;
                return MyButton(
                  color: Colors.red,
                  onPressed: isLoading ? null : _submit,
                  isLoading: isLoading,
                  child: const Text("Create Account"),
                );
              },
            ),
            SizedBox(height: 16),
            Row(
              children: [
                SizedBox(width: 100),
                Text("Already have an account? "),
                InkWell(
                  onTap:
                      () => Navigator.of(context).pushAndRemoveUntil(
                        DialogRoute(
                          context: context,
                          builder: (context) => LoginPage(),
                        ),
                        (route) => false,
                      ),
                  child: Text(
                    "Login to your Account ",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
