import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../logic_layer/providers/auth_provider.dart';
import '../logic_layer/providers/cart_provider.dart';
import '../logic_layer/providers/order_provider.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final cart = Provider.of<CartProvider>(context);
    final orders = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("My Account"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // profile header with avatar and name, email and stats
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.space32),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.primary, width: 2),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space16),
                  Text(
                    auth.currentUser?.name ?? "Guest",
                    style: AppTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    auth.currentUser?.email ?? "",
                    style: AppTheme.bodyLarge,
                  ),
                  const SizedBox(height: AppTheme.space24),

                  // live stats pulled from the providers
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat("Orders", "${orders.orderCount}"),
                      _buildStatDivider(),
                      _buildStat("Cart Items", "${cart.itemCount}"),
                      _buildStatDivider(),
                      _buildStat("Wishlist", "0"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.space24),

            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.space16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Account", style: AppTheme.titleMedium),
                  const SizedBox(height: AppTheme.space12),
                  // account options card orders and  notifications, settings here
                  Container(
                    decoration: AppTheme.cardDecoration(context),
                    child: Column(
                      children: [
                        _buildOption(
                          context,
                          Icons.shopping_bag_outlined,
                          "My Orders",
                          "View your order history",
                              () => Navigator.pushNamed(
                              context, AppConstants.orders),
                        ),
                        _buildDivider(),
                        _buildOption(
                          context,
                          Icons.notifications_none_outlined,
                          "Notifications",
                          "View your notifications",
                              () => Navigator.pushNamed(
                              context, AppConstants.notifications),
                        ),
                        _buildDivider(),
                        _buildOption(
                          context,
                          Icons.settings_outlined,
                          "Settings",
                          "App preferences",
                              () => Navigator.pushNamed(
                              context, AppConstants.settings),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTheme.space24),

                  // logout button with confirmation dialog
                  Container(
                    decoration: AppTheme.cardDecoration(context),
                    child: _buildOption(
                      context,
                      Icons.logout,
                      "Logout",
                      "Sign out of your account",
                          () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Logout"),
                            content: const Text(
                                "Are you sure you want to logout?"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "Cancel",
                                  style:
                                  TextStyle(color: AppTheme.lightGrey),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  final cartProvider =
                                  Provider.of<CartProvider>(context,
                                      listen: false);
                                  final orderProvider =
                                  Provider.of<OrderProvider>(context,
                                      listen: false);
                                  cartProvider.clearUser();
                                  orderProvider.clearUser();
                                  auth.logout();
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    AppConstants.welcome,
                                        (route) => false,
                                  );
                                },
                                child: const Text(
                                  "Logout",
                                  style: TextStyle(color: AppTheme.danger),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      isLogout: true,
                    ),
                  ),

                  const SizedBox(height: AppTheme.space32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // small widget for showing a stat number and  label orders and  cart items, etc
  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTheme.bodyLarge),
      ],
    );
  }

  // vertical divider between stats
  Widget _buildStatDivider() {
    return Container(
      height: 40,
      width: 1,
      color: AppTheme.primary.withValues(alpha: 0.3),
    );
  }

  // horizontal divider between options
  Widget _buildDivider() {
    return const Divider(height: 1, indent: 16, endIndent: 16);
  }

  // reusable row for each account option (icon + title + subtitle + arrow)
  Widget _buildOption(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap, {
        bool isLogout = false,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.space16,
          vertical: AppTheme.space12,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isLogout
                    ? AppTheme.danger.withValues(alpha: 0.1)
                    : AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isLogout ? AppTheme.danger : AppTheme.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isLogout ? AppTheme.danger : AppTheme.black,
                    ),
                  ),
                  Text(subtitle, style: AppTheme.bodyLarge),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: isLogout ? AppTheme.danger : AppTheme.lightGrey,
            ),
          ],
        ),
      ),
    );
  }
}