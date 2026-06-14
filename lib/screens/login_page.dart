import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../logic_layer/providers/auth_provider.dart';
import '../logic_layer/providers/cart_provider.dart';
import '../logic_layer/providers/order_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    final success = await auth.login(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    if (success && mounted) {
      // load this user's cart and orders after login
      cartProvider.setUser(auth.currentUser!.id!);
      orderProvider.setUser(auth.currentUser!.id!);
      Navigator.pushReplacementNamed(context, AppConstants.home);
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
              Text("Welcome Back", style: AppTheme.headlineLarge),
              const SizedBox(height: AppTheme.space8),
              Text("Login to continue shopping", style: AppTheme.bodyLarge),
              const SizedBox(height: AppTheme.space32),

              // email field
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: AppTheme.inputDecoration(
                  'Email',
                  icon: Icons.email_outlined,
                ),
              ),
              const SizedBox(height: AppTheme.space16),

              // password field
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: AppTheme.inputDecoration(
                  'Password',
                  icon: Icons.lock_outline,
                ),
              ),
              const SizedBox(height: AppTheme.space8),

              // show login error if there is one
              if (auth.errorMessage.isNotEmpty)
                Text(
                  auth.errorMessage,
                  style: const TextStyle(color: AppTheme.danger),
                ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text("Forgot Password?",
                      style: AppTheme.titleMedium),
                ),
              ),

              const SizedBox(height: AppTheme.space12),

              // login button shows loading spinner while logging in
              auth.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: AppTheme.primaryButton,
                  onPressed: _login,
                  child: const Text("Login"),
                ),
              ),

              const SizedBox(height: AppTheme.space24),

              // link to register page
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?", style: AppTheme.bodyLarge),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppConstants.register);
                    },
                    child: Text("Register Now",
                        style: AppTheme.titleMedium),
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