import 'package:api_auth_test/core/helpers/show_snackbar.dart';
import 'package:api_auth_test/core/service_locator/service_locator.dart';
import 'package:api_auth_test/features/auth/data/models/login_model.dart';
import 'package:api_auth_test/features/auth/data/repos/auth_repo_interface.dart';
import 'package:api_auth_test/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:api_auth_test/features/auth/presentation/views/widgets/auth_button.dart';
import 'package:api_auth_test/features/auth/presentation/views/widgets/auth_header.dart';
import 'package:api_auth_test/features/auth/presentation/views/widgets/auth_scaffold.dart';
import 'package:api_auth_test/features/auth/presentation/views/widgets/auth_text_field.dart';
import 'package:api_auth_test/features/products/presentation/views/screens/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void loginMethod(BuildContext context) async {
    final userModel = LoginModel(
      username: _usernameController.text,
      password: _passwordController.text,
    );
    if (userModel.password.isEmpty || userModel.username.isEmpty) {
      AppSnackbar.showSnackBar(
        context,
        message: "Password and Username are required",
      );
    } else {
      await context.read<AuthCubit>().login(user: userModel);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(repo: getIt<AuthRepoInterface>()),
      child: BlocConsumer<AuthCubit, AuthState>(
        builder: (context, state) {
          return AuthScaffold(
            isLoading: state is AuthLoading,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const AuthHeader(
                        iconColor: Colors.teal,
                        title: 'Welcome back',
                        subtitle: 'Sign in to continue',
                      ),
                      const SizedBox(height: 32),
                      AuthTextField(
                        controller: _usernameController,
                        label: 'Username',
                        icon: Icons.person_outline,
                      ),
                      const SizedBox(height: 16),
                      AuthTextField(
                        controller: _passwordController,
                        label: 'Password',
                        icon: Icons.lock_outline,
                        obscureText: true,
                        textInputAction: TextInputAction.done,
                      ),
                      const SizedBox(height: 24),
                      AuthButton(
                        label: 'Log in',
                        onPressed: () {
                          loginMethod(context);
                        },
                        isLoading: state is AuthLoading,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is AuthFailure) {
            AppSnackbar.showSnackBar(context, message: state.message);
          }
          if (state is AuthSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => ProductsScreen()),
            );
          }
        },
      ),
    );
  }
}
