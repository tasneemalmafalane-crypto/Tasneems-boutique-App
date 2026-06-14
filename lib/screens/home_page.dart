import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../logic_layer/providers/product_provider.dart';
import '../logic_layer/providers/cart_provider.dart';
import '../logic_layer/providers/auth_provider.dart';
import '../data_layer/models/product.dart';
import '../data_layer/models/cart_item.dart';
import '../screens/product_details_page.dart';
import '../screens/account_page.dart';
import '../screens/cart_page.dart';
import '../widgets/category_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // load products and cart once the page is built
    Future.microtask(() {
      Provider.of<ProductProvider>(context, listen: false).loadProducts();
      Provider.of<CartProvider>(context, listen: false).loadCart();
    });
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

                  // floating add to cart button on the image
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
                        if (mounted) {
                          // confirm to the user that it was added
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

            // product name and price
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

  // top banner with the boutique name/logo
  Widget _buildHero() {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/women.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black54, Colors.transparent],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, bottom: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "TASNEEM'S",
                style: AppTheme.headlineLarge.copyWith(
                  color: AppTheme.white,
                  fontSize: 30,
                ),
              ),
              Text(
                "BOUTIQUE",
                style: AppTheme.headlineLarge.copyWith(
                  color: AppTheme.primary,
                  fontSize: 30,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // row of category cards clothes and  bags, shoes
  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.space16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CategoryCard(
            image: "assets/images/dress.png",
            label: "Clothes",
            onTap: () {
              Navigator.pushNamed(
                context,
                AppConstants.category,
                arguments: AppConstants.clothes,
              );
            },
          ),
          CategoryCard(
            image: "assets/images/bags.png",
            label: "Bags",
            onTap: () {
              Navigator.pushNamed(
                context,
                AppConstants.category,
                arguments: AppConstants.bags,
              );
            },
          ),
          CategoryCard(
            image: "assets/images/shose (1).png",
            label: "Shoes",
            onTap: () {
              Navigator.pushNamed(
                context,
                AppConstants.category,
                arguments: AppConstants.shoes,
              );
            },
          ),
        ],
      ),
    );
  }

  // main scrollable content of the home tab
  Widget _buildHome() {
    final productProvider = Provider.of<ProductProvider>(context);
    final displayProducts = productProvider.filteredProducts.take(8).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHero(),
          const SizedBox(height: AppTheme.space24),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppTheme.space16),
            child: Text(
              "CATEGORIES",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: AppTheme.space12),
          _buildCategories(),
          const SizedBox(height: AppTheme.space24),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppTheme.space16),
            child: Text(
              "NEW ARRIVALS",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: AppTheme.space12),

          productProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppTheme.space16),
            itemCount: displayProducts.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              return _buildProductCard(displayProducts[index]);
            },
          ),

          const SizedBox(height: AppTheme.space32),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    // pages for the bottom navigation bar
    final pages = [
      _buildHome(),
      const CartPage(),
      const AccountPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Image.asset(
          'assets/images/logo2.png',
          height: 40,
          fit: BoxFit.contain,
        ),

        // cart icon with item count badge
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () => setState(() => _currentIndex = 1),
              ),
              if (cartProvider.itemCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppTheme.danger,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "${cartProvider.itemCount}",
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Account"),
        ],
      ),
    );
  }
}