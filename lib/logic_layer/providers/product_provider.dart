import 'package:flutter/material.dart';
import '../../data_layer/models/product.dart';
import '../../data_layer/repositories/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository _repository = ProductRepository();

  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;

  List<Product> get allProducts => _allProducts;
  List<Product> get filteredProducts => _filteredProducts;
  bool get isLoading => _isLoading;

  // load all products seeding default ones first if db is empty
  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    // make sure we have some products on first launch
    await _repository.insertDefaultProducts();

    _allProducts = await _repository.getAllProducts();
    _filteredProducts = _allProducts;

    _isLoading = false;
    notifyListeners();
  }

  // load products for a specific category used on category page
  Future<void> loadByCategory(String category) async {
    _isLoading = true;
    notifyListeners();

    _filteredProducts = await _repository.getProductsByCategory(category);

    _isLoading = false;
    notifyListeners();
  }

  // filter products by search query case insensitive
  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = _allProducts;
    } else {
      _filteredProducts = _allProducts
          .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
}