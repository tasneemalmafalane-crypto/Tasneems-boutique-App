import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../logic_layer/providers/auth_provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    // make sure both password fields match
    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    final success = await auth.register(
      nameController.text.trim(),
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account created successfully!")),
      );
      Navigator.pushReplacementNamed(context, AppConstants.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppTheme.horizontalPadding(context),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppTheme.space24),

              Text("Create Account", style: AppTheme.headlineLarge),
              const SizedBox(height: AppTheme.space8),
              Text("Register to start shopping", style: AppTheme.bodyLarge),
              const SizedBox(height: AppTheme.space32),

              // name field here
              TextField(
                controller: nameController,
                decoration: AppTheme.inputDecoration(
                  'Full Name',
                  icon: Icons.person_outline,
                ),
              ),
              const SizedBox(height: AppTheme.space16),

              // email field here
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: AppTheme.inputDecoration(
                  'Email',
                  icon: Icons.email_outlined,
                ),
              ),
              const SizedBox(height: AppTheme.space16),

              // Password field here
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: AppTheme.inputDecoration(
                  'Password',
                  icon: Icons.lock_outline,
                ),
              ),
              const SizedBox(height: AppTheme.space16),

              // confirm password field
              TextField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: AppTheme.inputDecoration(
                  'Confirm Password',
                  icon: Icons.lock_outline,
                ),
              ),

              const SizedBox(height: AppTheme.space8),

              // show error message if registration fails
              if (auth.errorMessage.isNotEmpty)
                Text(
                  auth.errorMessage,
                  style: const TextStyle(color: AppTheme.danger),
                ),

              const SizedBox(height: AppTheme.space24),

              // register button shows loading spinner while submitting
              auth.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: AppTheme.primaryButton,
                  onPressed: _register,
                  child: const Text("Register"),
                ),
              ),

              const SizedBox(height: AppTheme.space24),

              // link to login page
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?", style: AppTheme.bodyLarge),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                          context, AppConstants.login);
                    },
                    child: Text("Login", style: AppTheme.titleMedium),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}