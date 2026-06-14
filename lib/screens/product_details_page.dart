import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../data_layer/models/product.dart';
import '../data_layer/models/cart_item.dart';
import '../logic_layer/providers/cart_provider.dart';
import '../logic_layer/providers/auth_provider.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  String? selectedSize;


  // different size options depending on category shoes and clothes
  List<String> get sizes {
    if (widget.product.category == AppConstants.shoes) {
      return ["36", "37", "38", "39", "40", "41"];
    } else {
      return ["XS", "S", "M", "L", "XL"];
    }
  }

  // force user to pick a size for clothes and shoes before adding
  Future<void> _addToCart() async {
    if ((widget.product.category == AppConstants.clothes ||
        widget.product.category == AppConstants.shoes) &&
        selectedSize == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select a size"),
          backgroundColor: AppTheme.danger,
        ),
      );
      return;
    }

    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    await cartProvider.addItem(
      CartItem(
        userId: authProvider.currentUser?.id ?? 0,
        productId: widget.product.id!,
        name: widget.product.name,
        price: widget.product.price,
        image: widget.product.image,
        size: selectedSize,
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Added to cart!"),
          backgroundColor: AppTheme.primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // big product image at the top
            SizedBox(
              height: 600,
              width: double.infinity,
              child: Image.asset(
                widget.product.image,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppTheme.space16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.product.name,
                        style: AppTheme.headlineMedium,
                      ),
                      Text(
                        "${widget.product.price.toStringAsFixed(0)} TL",
                        style: AppTheme.headlineMedium.copyWith(
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppTheme.space16),

                  // show size options only for clothes and shoes
                  if (widget.product.category == AppConstants.clothes ||
                      widget.product.category == AppConstants.shoes) ...[
                    Text("Select Size", style: AppTheme.titleMedium),
                    const SizedBox(height: AppTheme.space8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: sizes.map((size) {
                        final isSelected = selectedSize == size;
                        return GestureDetector(
                          onTap: () => setState(() => selectedSize = size),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primary
                                  : AppTheme.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primary
                                    : AppTheme.lightGrey,
                              ),
                            ),
                            child: Text(
                              size,
                              style: TextStyle(
                                color: isSelected
                                    ? AppTheme.white
                                    : AppTheme.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppTheme.space16),
                  ],

                  const SizedBox(height: AppTheme.space24),

                  // add to cart button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: AppTheme.primaryButton,
                      onPressed: _addToCart,
                      child: const Text("Add to Cart"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}