import 'package:lost_and_found_starter/app/routes/app_routes.dart';
import 'package:lost_and_found_starter/core/utils/validators.dart';
import 'package:lost_and_found_starter/core/widgets/my_dropdown_field.dart';
import 'package:lost_and_found_starter/core/widgets/my_loading_button.dart';
import 'package:lost_and_found_starter/core/widgets/my_password_field.dart';
import 'package:lost_and_found_starter/core/widgets/my_text_field.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool get _isLoading => false;
  bool get _isLoadingBatches => false;

  static const _genders = ['Male', 'Female', 'Other', 'Prefer not to say'];
  String? _selectedGender;

  static const _batches = [
    '37-A',
    '37-B',
    '38-A',
    '38-B',
    '39-A',
    '39-B',
    '40-A',
    '40-B',
    '41-A',
    '41-B',
    '42-A',
    '42-B',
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
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 32),
                  MyTextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    labelText: 'Full Name',
                    prefixIcon: Icons.person_outline,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  MyTextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    labelText: 'Email',
                    hintText: '@softwarica.edu.np',
                    prefixIcon: Icons.email_outlined,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 16),
                  MyTextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    labelText: 'Phone Number',
                    prefixIcon: Icons.phone_outlined,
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
                                    Flexible(child: Text(g)),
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
                  MyDropdownField<String>(
                    labelText: 'Batch',
                    prefixIcon: Icons.school_outlined,
                    items: _batches,
                    itemLabel: (batch) => batch,
                    value: _selectedBatch,
                    isLoading: _isLoadingBatches,
                    loadingText: 'Loading batches...',
                    onChanged: (value) =>
                        setState(() => _selectedBatch = value),
                    validator: (value) =>
                        value == null ? 'Please select your batch' : null,
                  ),
                  const SizedBox(height: 16),
                  MyPasswordField(
                    controller: _passwordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  MyPasswordField(
                    controller: _confirmPasswordController,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _signup(),
                    labelText: 'Confirm Password',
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
                  MyLoadingButton(
                    text: 'Sign Up',
                    loadingText: 'Signing up...',
                    icon: Icons.person_add_alt_1,
                    isLoading: _isLoading,
                    onPressed: _signup,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text('Already have an account?'),
                      TextButton(
                        onPressed: () => AppRoutes.pop(context),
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
