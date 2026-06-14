import 'package:flutter/material.dart';
import '../../data_layer/models/cart_item.dart';
import '../../data_layer/repositories/cart_repository.dart';

class CartProvider extends ChangeNotifier {
  final CartRepository _repository = CartRepository();

  List<CartItem> _items = [];
  bool _isLoading = false;
  int _userId = 0;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  double get total => _repository.calculateTotal(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // called after login to load this user's cart
  void setUser(int userId) {
    _userId = userId;
    loadCart();
  }

  // reset cart on logout
  void clearUser() {
    _userId = 0;
    _items = [];
    notifyListeners();
  }

  // fetch cart items from db for current user
  Future<void> loadCart() async {
    if (_userId == 0) return;
    _isLoading = true;
    notifyListeners();

    _items = await _repository.getCartItems(_userId);

    _isLoading = false;
    notifyListeners();
  }

  // add a product to the cart
  Future<void> addItem(CartItem item) async {
    await _repository.addCartItem(item);
    await loadCart();
  }

  // increase quantity the button
  Future<void> increaseQty(int index) async {
    final item = _items[index];
    await _repository.increaseQuantity(item.id!, item.quantity);
    await loadCart();
  }

  // decrease quantity the button
  Future<void> decreaseQty(int index) async {
    final item = _items[index];
    await _repository.decreaseQuantity(item.id!, item.quantity);
    await loadCart();
  }

  // remove an item from the cart completely
  Future<void> removeItem(int index) async {
    final item = _items[index];
    await _repository.removeCartItem(item.id!);
    await loadCart();
  }

  // empty the whole cart after checkout
  Future<void> clearCart() async {
    await _repository.clearCart(_userId);
    await loadCart();
  }
}