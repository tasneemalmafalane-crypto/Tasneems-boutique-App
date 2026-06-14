import '../dao/product_dao.dart';
import '../models/product.dart';

class ProductRepository {
  final ProductDao _productDao = ProductDao();

  // here add a new product
  Future<int> addProduct(Product product) async {
    return await _productDao.insertProduct(product);
  }

  // get all products
  Future<List<Product>> getAllProducts() async {
    return await _productDao.getAllProducts();
  }

  // get products filtered by category
  Future<List<Product>> getProductsByCategory(String category) async {
    return await _productDao.getProductsByCategory(category);
  }

  // update product details
  Future<int> updateProduct(Product product) async {
    return await _productDao.updateProduct(product);
  }

  // delete a product
  Future<int> deleteProduct(int id) async {
    return await _productDao.deleteProduct(id);
  }

  // seed the database with default products on first run
  Future<void> insertDefaultProducts() async {
    final existing = await _productDao.getAllProducts();
    if (existing.isNotEmpty) return;

    final defaultProducts = [
      // clothes
      Product(name: "Summer Blouse", price: 2200, image: "assets/images/blouse.png.webp", category: "clothes"),
      Product(name: "Elegant Outfit", price: 3200, image: "assets/images/Elegant Outfit.png.webp", category: "clothes"),
      Product(name: "Shirt", price: 1900, image: "assets/images/shirt.png.webp", category: "clothes"),
      Product(name: "Fashion Dress", price: 4600, image: "assets/images/Fashion Dress.png.webp", category: "clothes"),
      Product(name: "Summer Look", price: 7450, image: "assets/images/dress3.png.webp", category: "clothes"),
      Product(name: "New Suit", price: 2400, image: "assets/images/suit1.png.webp", category: "clothes"),
      Product(name: "Modern Style", price: 5100, image: "assets/images/dress1.png.webp", category: "clothes"),
      Product(name: "New Set", price: 3300, image: "assets/images/set.png.webp", category: "clothes"),

      // bags
      Product(name: "Luxury Bag", price: 1500, image: "assets/images/Luxury Designer Bag.png", category: "bags"),
      Product(name: "Classic Handbag", price: 1800, image: "assets/images/Classic Handbag.png", category: "bags"),
      Product(name: "Evening Bag", price: 1200, image: "assets/images/Evening Bag.png", category: "bags"),
      Product(name: "Brown Leather Bag", price: 2000, image: "assets/images/Brown Leather Bag.png", category: "bags"),
      Product(name: "Mini Bag", price: 900, image: "assets/images/Mini Bag.png", category: "bags"),
      Product(name: "Designer Bag", price: 2500, image: "assets/images/Designer Bag.png", category: "bags"),
      Product(name: "Summer Straw Bag", price: 2300, image: "assets/images/SummerStrawBag.png", category: "bags"),
      Product(name: "Elegant Bag", price: 2300, image: "assets/images/Elegant Bag.png", category: "bags"),



      // shoes
      Product(name: "Elegant Sandals", price: 1100, image: "assets/images/Elegant Closed Toe Sandals.png", category: "shoes"),
      Product(name: "Beach Sandals", price: 1800, image: "assets/images/BeachSandals.png", category: "shoes"),
      Product(name: "Crystal Party Heels", price: 1800, image: "assets/images/CrystalPartyHeels.png", category: "shoes"),
      Product(name: "Closed-Toe Slippers", price: 1800, image: "assets/images/Closed-Toe Slippers.png", category: "shoes"),
      Product(name: "Brown Heels", price: 1800, image: "assets/images/ElegantHighHeels.png", category: "shoes"),
      Product(name: "Golden Strap Heels.", price: 1800, image: "assets/images/GoldenStrapHeels.png", category: "shoes"),
      Product(name: "Pink Party Heels", price: 1800, image: "assets/images/PinkPartyHeels.png", category: "shoes"),
      Product(name: "Summer Sandals", price: 1800, image: "assets/images/SummerSandals.png", category: "shoes"),

    ];

    for (final product in defaultProducts) {
      await _productDao.insertProduct(product);
    }
  }
}