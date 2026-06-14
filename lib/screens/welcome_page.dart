import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/constants.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // background image here  do not forget
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset(
              'assets/images/welcomepage.png',
              fit: BoxFit.cover,
            ),
          ),

          // dark gradient overlay so text and buttons stay readable
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black87,
                ],
              ),
            ),
          ),

          // shop now button at the bottom
          Padding(
            padding: const EdgeInsets.all(AppTheme.space32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppTheme.space32),

                // shop now button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: AppTheme.primaryButton,
                    onPressed: () {
                      // bottom sheet with login and register options
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: AppTheme.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        builder: (_) => Padding(
                          padding: const EdgeInsets.all(AppTheme.space32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Welcome!",
                                style: AppTheme.headlineMedium,
                              ),
                              const SizedBox(height: AppTheme.space8),
                              Text(
                                "Login or create a new account",
                                style: AppTheme.bodyLarge,
                              ),
                              const SizedBox(height: AppTheme.space24),

                              // login button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: AppTheme.primaryButton,
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pushNamed(
                                        context, AppConstants.login);
                                  },
                                  child: const Text("Login"),
                                ),
                              ),

                              const SizedBox(height: AppTheme.space16),

                              // register button
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppTheme.primary,
                                    minimumSize:
                                    const Size(double.infinity, 50),
                                    side: const BorderSide(
                                        color: AppTheme.primary),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pushNamed(
                                        context, AppConstants.register);
                                  },
                                  child: const Text("Register"),
                                ),
                              ),
                              const SizedBox(height: AppTheme.space16),
                            ],
                          ),
                        ),
                      );
                    },
                    child: const Text("Shop Now"),
                  ),
                ),

                const SizedBox(height: AppTheme.space32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}