import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/constants.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.space32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // success icon here
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 80,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(height: AppTheme.space24),

              Text(
                "Order Placed!",
                style: AppTheme.headlineLarge,
              ),

              const SizedBox(height: AppTheme.space12),

              Text(
                "Your order has been placed successfully. We will deliver it to you soon!",
                style: AppTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppTheme.space32),

              // takes user back to home and clears the navigation stack
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: AppTheme.primaryButton,
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppConstants.home,
                          (route) => false,
                    );
                  },
                  child: const Text("Back to Home"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}