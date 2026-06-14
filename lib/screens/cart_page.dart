import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../logic_layer/providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppConstants.home);
          },
        ),
      ),
      body: cartProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : cartProvider.items.isEmpty
      // empty cart view
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              size: 80,
              color: AppTheme.lightGrey,
            ),
            const SizedBox(height: 16),
            Text(
              "Your cart is empty",
              style: AppTheme.headlineMedium.copyWith(
                color: AppTheme.lightGrey,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: AppTheme.primaryButton.copyWith(
                minimumSize: WidgetStateProperty.all(
                  const Size(200, 45),
                ),
              ),
              onPressed: () {
                Navigator.pushReplacementNamed(
                    context, AppConstants.home);
              },
              child: const Text("Continue Shopping"),
            ),
          ],
        ),
      )
      // cart with items
          : Column(
        children: [
          // list of cart items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppTheme.space16),
              itemCount: cartProvider.items.length,
              itemBuilder: (context, index) {
                final item = cartProvider.items[index];

                return Container(
                  margin: const EdgeInsets.only(
                      bottom: AppTheme.space12),
                  padding: const EdgeInsets.all(AppTheme.space12),
                  decoration: AppTheme.cardDecoration(context),
                  child: Row(
                    children: [
                      // Image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          item.image,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Name and Price
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (item.size != null)
                              Text(
                                "Size: ${item.size}",
                                style: AppTheme.bodyLarge,
                              ),
                            Text(
                              "${item.price.toStringAsFixed(0)} TL",
                              style: const TextStyle(
                                color: AppTheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // + / - buttons to change quantity
                      Row(
                        children: [
                          IconButton(
                            onPressed: () =>
                                cartProvider.decreaseQty(index),
                            icon: const Icon(
                                Icons.remove_circle_outline),
                            color: AppTheme.primary,
                          ),
                          Text(
                            "${item.quantity}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          // delete item button
                          IconButton(
                            onPressed: () =>
                                cartProvider.increaseQty(index),
                            icon: const Icon(
                                Icons.add_circle_outline),
                            color: AppTheme.primary,
                          ),
                        ],
                      ),

                      // delete item button
                      IconButton(
                        onPressed: () =>
                            cartProvider.removeItem(index),
                        icon: const Icon(Icons.delete_outline),
                        color: AppTheme.danger,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // bottom section with total and  checkout button
          Container(
            padding: const EdgeInsets.all(AppTheme.space16),
            decoration: const BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${cartProvider.total.toStringAsFixed(2)} TL",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.space12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: AppTheme.primaryButton,
                    onPressed: () {
                      Navigator.pushNamed(
                          context, AppConstants.checkout);
                    },
                    child: const Text("Checkout"),
                  ),
                ),
                const SizedBox(height: AppTheme.space8),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                          context, AppConstants.home);
                    },
                    child: const Text(
                      "Continue Shopping",
                      style: TextStyle(color: AppTheme.primary),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}