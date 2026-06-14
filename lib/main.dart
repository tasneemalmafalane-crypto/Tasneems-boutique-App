import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'logic_layer/providers/auth_provider.dart';
import 'logic_layer/providers/cart_provider.dart';
import 'logic_layer/providers/product_provider.dart';
import 'logic_layer/providers/order_provider.dart';

import 'core/router.dart';
import 'core/constants.dart';
import 'core/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // all the providers used across the app
    providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],

      // listen to theme changes so switching dark and light mode rebuilds the app
      child: ValueListenableBuilder(
        valueListenable: AppTheme.themeNotifier,

        builder: (context, ThemeMode currentMode, child) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,

            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,

            themeMode: currentMode,

            onGenerateRoute: AppRouter.generateRoute,
            initialRoute: AppConstants.splash,
          );
        },
      ),
    );
    // end of MyApp build

  }
}