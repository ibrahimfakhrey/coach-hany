import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../localization/app_localizations.dart';
import '../utils/constants.dart';
import '../utils/theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/language_toggle.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    final success = await authProvider.login(
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    final loc = AppLocalizations.of(context);
    
    if (success) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authProvider.error ?? loc.invalidCredentials,
            textAlign: TextAlign.center,
          ),
          backgroundColor: AppColors.error,
        ),
      );
      authProvider.clearError();
    }
  }

  Future<void> _deleteAccount() async {
    final loc = AppLocalizations.of(context);
    
    // Only validate phone
    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            loc.phoneRequired,
            textAlign: TextAlign.center,
          ),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    // Show confirmation dialog
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          loc.isArabic ? 'حذف الحساب' : 'Delete Account',
          textAlign: TextAlign.center,
        ),
        content: Text(
          loc.isArabic 
              ? 'هل أنت متأكد من رغبتك في حذف حسابك؟ سيتم حذف جميع بياناتك المرتبطة برقم الهاتف هذا.'
              : 'Are you sure you want to delete your account? All data associated with this phone number will be deleted.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(loc.no),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(loc.yes, style: const TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirm != true) return;
    
    if (!mounted) return;

    final result = await authProvider.deleteAccount(
      phone: _phoneController.text.trim(),
    );

    if (!mounted) return;

    if (result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            loc.isArabic 
                ? 'تم حذف الحساب: ${result['message']}'
                : 'Account deleted: ${result['message']}',
            textAlign: TextAlign.center,
          ),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            loc.isArabic 
                ? 'فشل حذف الحساب: ${result['message'] ?? result['error']}'
                : 'Failed to delete account: ${result['message'] ?? result['error']}',
            textAlign: TextAlign.center,
          ),
          backgroundColor: AppColors.error,
        ),
      );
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
                          width: 120,
                          height: 120,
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
                                  size: 50,
                                  color: AppColors.primaryTeal,
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Title
                        Text(
                          loc.login,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Login card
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
                              const SizedBox(height: 24),
                              // Login button
                              Consumer<AuthProvider>(
                                builder: (context, auth, child) {
                                  return CustomButton(
                                    text: loc.login,
                                    isLoading: auth.isLoading,
                                    onPressed: _login,
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              // Delete Account button
                              Consumer<AuthProvider>(
                                builder: (context, auth, child) {
                                  return CustomButton(
                                    text: loc.isArabic ? 'حذف الحساب' : 'Delete Account',
                                    isLoading: auth.isLoading,
                                    onPressed: _deleteAccount,
                                    backgroundColor: AppColors.error,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Register link
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: Text(
                            loc.noAccount,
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
