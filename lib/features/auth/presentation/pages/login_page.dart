import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lost_and_found_starter/app/di/service_locator.dart';
import 'package:lost_and_found_starter/core/snackbar/my_snackbar.dart';
import 'package:lost_and_found_starter/core/utils/validators.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/login_usecase.dart';
import 'package:lost_and_found_starter/features/auth/presentation/pages/signup_page.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_event.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_state.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_viewmodel.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_event.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_viewmodel.dart';
import 'package:lost_and_found_starter/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthViewModel>().add(
        LoginEvent(
          LoginParams(
            email: _emailController.text,
            password: _passwordController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Login',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      hintText: '@softwarica.edu.np',
                      prefixIcon: Icon(Icons.email_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _login(),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  BlocConsumer<AuthViewModel, AuthState>(
                    listener: (context, state) {
                      if (state.status == AuthStatus.failure) {
                        showSnackbar(
                          context: context,
                          message: state.errorMessage ?? 'Login failed',
                        );
                      } else if (state.status == AuthStatus.success) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DashboardPage(),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state.status == AuthStatus.loading;
                      return FilledButton(
                        onPressed: isLoading ? null : _login,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Login'),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MultiBlocProvider(
                              providers: [
                                BlocProvider(
                                  create: (_) =>
                                      sl<BatchViewModel>()
                                        ..add(const LoadBatchesEvent()),
                                ),
                                BlocProvider(
                                  create: (_) => sl<AuthViewModel>(),
                                ),
                              ],
                              child: const SignupPage(),
                            ),
                          ),
                        ),
                        child: const Text('Sign up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
