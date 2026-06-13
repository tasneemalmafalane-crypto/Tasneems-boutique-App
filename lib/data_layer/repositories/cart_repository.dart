import '../dao/cart_dao.dart';
import '../models/cart_item.dart';

class CartRepository {
  final CartDao _cartDao = CartDao();

  // Add item to cart
  Future<int> addCartItem(CartItem item) async {
    return await _cartDao.insertCartItem(item);
  }

  // Get cart items by userId
  Future<List<CartItem>> getCartItems(int userId) async {
    return await _cartDao.getCartItemsByUser(userId);
  }

  // Increase quantity
  Future<int> increaseQuantity(int id, int currentQuantity) async {
    return await _cartDao.updateQuantity(id, currentQuantity + 1);
  }

  // Decrease quantity
  Future<int> decreaseQuantity(int id, int currentQuantity) async {
    if (currentQuantity > 1) {
      return await _cartDao.updateQuantity(id, currentQuantity - 1);
    }
    return 0;
  }

  // Remove item
  Future<int> removeCartItem(int id) async {
    return await _cartDao.deleteCartItem(id);
  }

  // Clear cart by userId
  Future<int> clearCart(int userId) async {
    return await _cartDao.clearCartByUser(userId);
  }

  // Calculate total
  double calculateTotal(List<CartItem> items) {
    double total = 0;
    for (var item in items) {
      total += item.price * item.quantity;
    }
    return total;
  }
}