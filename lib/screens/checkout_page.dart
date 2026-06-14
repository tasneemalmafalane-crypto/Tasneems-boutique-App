import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../logic_layer/providers/cart_provider.dart';
import '../logic_layer/providers/order_provider.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final cardNumberController = TextEditingController();
  final cardHolderController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();

  String _selectedPayment = 'Credit Card';

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    cardNumberController.dispose();
    cardHolderController.dispose();
    expiryController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    // make sure delivery info is filled
    if (nameController.text.isEmpty ||
        addressController.text.isEmpty ||
        phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill in all delivery fields"),
          backgroundColor: AppTheme.danger,
        ),
      );
      return;
    }

    // make sure card details are filled if paying by card
    if (_selectedPayment == 'Credit Card') {
      if (cardNumberController.text.isEmpty ||
          cardHolderController.text.isEmpty ||
          expiryController.text.isEmpty ||
          cvvController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please fill in all card details"),
            backgroundColor: AppTheme.danger,
          ),
        );
        return;
      }
    }

    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    // save the order to the database
    await orderProvider.addOrder(
      total: cartProvider.total,
      items: "${cartProvider.itemCount} items",
      address: addressController.text.trim(),
      paymentMethod: _selectedPayment,
    );

    // empty the cart after a successful order
    await cartProvider.clearCart();

    if (mounted) {
      Navigator.pushReplacementNamed(context, AppConstants.orderSuccess);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.space16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // delivery info section
            Text("Delivery Information", style: AppTheme.titleMedium),
            const SizedBox(height: AppTheme.space12),

            Container(
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: AppTheme.cardDecoration(context),
              child: Column(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: AppTheme.inputDecoration(
                      'Full Name',
                      icon: Icons.person_outline,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space12),
                  TextField(
                    controller: addressController,
                    decoration: AppTheme.inputDecoration(
                      'Delivery Address',
                      icon: Icons.location_on_outlined,
                    ),
                  ),
                  const SizedBox(height: AppTheme.space12),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: AppTheme.inputDecoration(
                      'Phone Number',
                      icon: Icons.phone_outlined,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.space24),

            // payment method section
            Text("Payment Method", style: AppTheme.titleMedium),
            const SizedBox(height: AppTheme.space12),

            Container(
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: AppTheme.cardDecoration(context),
              child: Column(
                children: [
                  // radio buttons for choosing payment method
                  ...['Credit Card', 'Cash on Delivery'].map((method) {
                    return RadioListTile(
                      title: Text(method),
                      value: method,
                      groupValue: _selectedPayment,
                      activeColor: AppTheme.primary,
                      onChanged: (value) {
                        setState(() => _selectedPayment = value!);
                      },
                    );
                  }),

                  // show card fields only if credit card is selected
                  if (_selectedPayment == 'Credit Card') ...[
                    const Divider(),
                    const SizedBox(height: AppTheme.space8),

                    TextField(
                      controller: cardNumberController,
                      keyboardType: TextInputType.number,
                      maxLength: 16,
                      decoration: AppTheme.inputDecoration(
                        'Card Number',
                        icon: Icons.credit_card,
                      ),
                    ),
                    const SizedBox(height: AppTheme.space12),

                    TextField(
                      controller: cardHolderController,
                      decoration: AppTheme.inputDecoration(
                        'Card Holder Name',
                        icon: Icons.person_outline,
                      ),
                    ),
                    const SizedBox(height: AppTheme.space12),

                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: expiryController,
                            keyboardType: TextInputType.datetime,
                            maxLength: 5,
                            decoration: AppTheme.inputDecoration(
                              'MM/YY',
                              icon: Icons.calendar_today_outlined,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.space12),
                        Expanded(
                          child: TextField(
                            controller: cvvController,
                            keyboardType: TextInputType.number,
                            maxLength: 3,
                            obscureText: true,
                            decoration: AppTheme.inputDecoration(
                              'CVV',
                              icon: Icons.lock_outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppTheme.space24),

            // order summary section
            Text("Order Summary", style: AppTheme.titleMedium),
            const SizedBox(height: AppTheme.space12),

            Container(
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: AppTheme.cardDecoration(context),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Items"),
                      Text("${cartProvider.itemCount} items"),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "${cartProvider.total.toStringAsFixed(2)} TL",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.space32),

            // place order button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: AppTheme.primaryButton,
                onPressed: _placeOrder,
                child: const Text("Place Order"),
              ),
            ),

            const SizedBox(height: AppTheme.space32),
          ],
        ),
      ),
    );
  }
}