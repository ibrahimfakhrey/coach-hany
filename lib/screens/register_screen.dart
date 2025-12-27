import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../localization/app_localizations.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/language_toggle.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final loc = AppLocalizations.of(context);
    
    final success = await authProvider.register(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            loc.isArabic 
                ? 'تم إنشاء الحساب بنجاح! يمكنك تسجيل الدخول الآن'
                : 'Account created successfully! You can now login',
            textAlign: TextAlign.center,
          ),
          backgroundColor: AppColors.primaryTeal,
        ),
      );
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authProvider.error ?? loc.errorOccurred,
            textAlign: TextAlign.center,
          ),
          backgroundColor: AppColors.error,
        ),
      );
      authProvider.clearError();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    return Scaffold(
      body: Container(
        decoration: AppTheme.gradientBackground,
        child: SafeArea(
          child: Stack(
            children: [
              // Language toggle in top corner
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: const [
                    LanguageToggleButton(),
                  ],
                ),
              ),
              // Main content
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.deepGreen.withOpacity(0.3),
                                blurRadius: 15,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/logo.png',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.fitness_center,
                                  size: 45,
                                  color: AppColors.primaryTeal,
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Title
                        Text(
                          loc.register,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Register card
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.deepGreen.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Name field
                              CustomTextField(
                                controller: _nameController,
                                hintText: loc.name,
                                prefixIcon: const Icon(Icons.person, color: AppColors.primaryTeal),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return loc.nameRequired;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              // Phone field
                              CustomTextField(
                                controller: _phoneController,
                                hintText: loc.phone,
                                keyboardType: TextInputType.phone,
                                prefixIcon: const Icon(Icons.phone, color: AppColors.primaryTeal),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return loc.phoneRequired;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              // Password field
                              CustomTextField(
                                controller: _passwordController,
                                hintText: loc.password,
                                obscureText: _obscurePassword,
                                prefixIcon: const Icon(Icons.lock, color: AppColors.primaryTeal),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                    color: AppColors.deepGreen,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return loc.passwordRequired;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              // Confirm password field
                              CustomTextField(
                                controller: _confirmPasswordController,
                                hintText: loc.confirmPassword,
                                obscureText: _obscureConfirmPassword,
                                prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primaryTeal),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                                    color: AppColors.deepGreen,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscureConfirmPassword = !_obscureConfirmPassword;
                                    });
                                  },
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return loc.passwordRequired;
                                  }
                                  if (value != _passwordController.text) {
                                    return loc.passwordsNotMatch;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 24),
                              // Register button
                              Consumer<AuthProvider>(
                                builder: (context, auth, child) {
                                  return CustomButton(
                                    text: loc.register,
                                    isLoading: auth.isLoading,
                                    onPressed: _register,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Login link
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            loc.hasAccount,
                            style: const TextStyle(
                              color: AppColors.lightMint,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
