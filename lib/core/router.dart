import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/welcome_page.dart';
import '../screens/login_page.dart';
import '../screens/register_page.dart';
import '../screens/home_page.dart';
import '../screens/cart_page.dart';
import '../screens/checkout_page.dart';
import '../screens/order_success_page.dart';
import '../screens/account_page.dart';
import '../screens/settings_page.dart';
import '../screens/orders_page.dart';
import '../screens/notifications_page.dart';
import '../screens/category_page.dart';
import 'constants.dart';

// centralized router so I don't have to write navigator push everywhere
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
    // splash screen on app launch
      case AppConstants.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppConstants.welcome:
        return MaterialPageRoute(builder: (_) => const WelcomePage());

      case AppConstants.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case AppConstants.register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());

    // home page goes here after login
      case AppConstants.home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case AppConstants.cart:
        return MaterialPageRoute(builder: (_) => const CartPage());

      case AppConstants.checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutPage());
    // shown after order is placed successfully
      case AppConstants.orderSuccess:
        return MaterialPageRoute(builder: (_) => const OrderSuccessPage());

      case AppConstants.account:
        return MaterialPageRoute(builder: (_) => const AccountPage());

      case AppConstants.settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());

      case AppConstants.orders:
        return MaterialPageRoute(builder: (_) => const OrdersPage());

      case AppConstants.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
    // need to pass category name when navigating here
      case AppConstants.category:
        final categoryName = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => CategoryPage(category: categoryName),
        );
    // fallback just send back to splash if route not found
      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}