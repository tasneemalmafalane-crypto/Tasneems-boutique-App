import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../data_layer/models/product.dart';
import '../data_layer/models/cart_item.dart';
import '../logic_layer/providers/product_provider.dart';
import '../logic_layer/providers/cart_provider.dart';
import '../logic_layer/providers/auth_provider.dart';
import '../screens/product_details_page.dart';

class CategoryPage extends StatefulWidget {
  final String category;

  const CategoryPage({super.key, required this.category});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ProductProvider>(context, listen: false)
          .loadByCategory(widget.category);
    });
  }

  // returns the title shown in the app bar based on the category
  String get categoryTitle {
    switch (widget.category) {
      case AppConstants.clothes:
        return "👗 Clothes";
      case AppConstants.bags:
        return "👜 Bags";
      case AppConstants.shoes:
        return "👠 Shoes";
      default:
        return "Products";
    }
  }

  // builds a single product card for the grid
  Widget _buildProductCard(Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsPage(product: product),
          ),
        );
      },
      child: Container(
        decoration: AppTheme.cardDecoration(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.asset(
                      product.image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),

                  // floating add-to-cart button on the image
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () async {
                        final cartProvider = Provider.of<CartProvider>(
                            context,
                            listen: false);
                        final authProvider = Provider.of<AuthProvider>(
                            context,
                            listen: false);

                        await cartProvider.addItem(
                          CartItem(
                            userId: authProvider.currentUser?.id ?? 0,
                            productId: product.id ?? 0,
                            name: product.name,
                            price: product.price,
                            image: product.image,
                          ),
                        );
                        // confirm to the user that it was added
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${product.name} added to cart!"),
                              backgroundColor: AppTheme.primary,
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppTheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add_shopping_cart,
                          color: AppTheme.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // product name and price below the image
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${product.price.toStringAsFixed(0)} TL",
                    style: const TextStyle(color: AppTheme.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryTitle),
        centerTitle: true,
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : productProvider.filteredProducts.isEmpty
          ? Center(
        // nothing found in this category
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off,
              size: 80,
              color: AppTheme.lightGrey,
            ),
            const SizedBox(height: 16),
            Text(
              "No products found",
              style: AppTheme.headlineMedium.copyWith(
                color: AppTheme.lightGrey,
              ),
            ),
          ],
        ),
      )
      // grid of products 2 per row
          : GridView.builder(
        padding: const EdgeInsets.all(AppTheme.space16),
        itemCount: productProvider.filteredProducts.length,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          return _buildProductCard(
              productProvider.filteredProducts[index]);
        },
      ),
    );
  }
}