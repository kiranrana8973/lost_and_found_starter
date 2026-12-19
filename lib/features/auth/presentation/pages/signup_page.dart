import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lost_and_found_starter/core/snackbar/my_snackbar.dart';
import 'package:lost_and_found_starter/core/utils/validators.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/register_usecase.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_event.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_state.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_viewmodel.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_state.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_viewmodel.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(
    text: 'John Doe',
  ); // pre-filled for testing
  final _emailController = TextEditingController(
    text: 'john.doe@softwarica.edu.np',
  ); // pre-filled for testing
  final _phoneController = TextEditingController(
    text: '9800000000',
  ); // pre-filled for testing
  final _passwordController = TextEditingController(
    text: 'Password123!',
  ); // pre-filled for testing
  final _confirmPasswordController = TextEditingController(
    text: 'Password123!',
  ); // pre-filled for testing
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  static const _genders = ['Male', 'Female', 'Other', 'Prefer not to say'];
  String? _selectedGender;

  static final _batches = [
    for (var year = 37; year <= 42; year++)
      for (final section in ['A', 'B']) '$year-$section',
  ];
  String? _selectedBatch;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _signup() {
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthViewModel>().add(
      RegisterEvent(
        RegisterParams(
          fullName: _nameController.text,
          email: _emailController.text,
          phoneNumber: _phoneController.text,
          gender: _selectedGender!,
          batchId: _selectedBatch!,
          password: _passwordController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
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
                    'Create Account',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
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
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly, // only 0-9
                      LengthLimitingTextInputFormatter(10), // max 10 characters
                    ],
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your phone number';
                      }
                      if (value.trim().length < 10) {
                        return 'Please enter a valid phone number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  FormField<String>(
                    initialValue: _selectedGender,
                    validator: (value) =>
                        value == null ? 'Please select your gender' : null,
                    builder: (field) => InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Gender',
                        prefixIcon: const Icon(Icons.wc_outlined),
                        border: const OutlineInputBorder(),
                        errorText: field.errorText,
                      ),
                      child: RadioGroup<String>(
                        groupValue: field.value,
                        onChanged: (value) {
                          setState(() => _selectedGender = value);
                          field.didChange(value);
                        },
                        child: Wrap(
                          spacing: 8,
                          children: [
                            for (final g in _genders)
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () {
                                  setState(() => _selectedGender = g);
                                  field.didChange(g);
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Radio<String>(value: g),
                                    Text(g),
                                    const SizedBox(width: 8),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<BatchViewModel, BatchState>(
                    builder: (context, state) {
                      final isLoading =
                          state.status == BatchStatus.initial ||
                          state.status == BatchStatus.loading;
                      final hasError = state.status == BatchStatus.failure;

                      return DropdownButtonFormField<String>(
                        initialValue: _selectedBatch,
                        decoration: InputDecoration(
                          labelText: 'Select Batch',
                          prefixIcon: const Icon(Icons.school_outlined),
                          border: const OutlineInputBorder(),
                          helperText: isLoading
                              ? 'Loading batches...'
                              : hasError
                              ? (state.errorMessage) ?? "could not load batches"
                              : null,
                          helperStyle: hasError
                              ? TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                )
                              : null,
                        ),

                        items: state.batches
                            .map(
                              (b) => DropdownMenuItem(
                                value: b.batchId,
                                child: Text(b.name),
                              ),
                            )
                            .toList(),
                        onChanged: isLoading
                            ? null
                            : (value) => setState(() => _selectedBatch = value),
                        validator: (value) =>
                            value == null ? 'Please select your batch' : null,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.next,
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
                        return 'Please enter a password';
                      }
                      if (value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _obscureConfirmPassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _signup(),
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () => setState(
                          () => _obscureConfirmPassword =
                              !_obscureConfirmPassword,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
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
                          message: state.errorMessage ?? 'Signup failed',
                        );
                      } else if (state.status == AuthStatus.success) {
                        showSnackbar(
                          context: context,
                          message: 'Account created. Please login.',
                          color: Colors.green,
                        );
                        Navigator.pop(context); // back to login
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state.status == AuthStatus.loading;
                      return FilledButton(
                        onPressed: isLoading ? null : _signup,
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
                            : const Text('Sign Up'),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already have an account?'),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Login'),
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
