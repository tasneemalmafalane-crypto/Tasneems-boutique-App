import '../dao/cart_dao.dart';
import '../models/cart_item.dart';

class CartRepository {
  final CartDao _cartDao = CartDao();

  // add item to cart
  Future<int> addCartItem(CartItem item) async {
    return await _cartDao.insertCartItem(item);
  }

  // get all cart items for this user
  Future<List<CartItem>> getCartItems(int userId) async {
    return await _cartDao.getCartItemsByUser(userId);
  }

  // increase quantity by 1 when user taps
  Future<int> increaseQuantity(int id, int currentQuantity) async {
    return await _cartDao.updateQuantity(id, currentQuantity + 1);
  }

  // decrease quantity by 1 but don't go below 1
  Future<int> decreaseQuantity(int id, int currentQuantity) async {
    if (currentQuantity > 1) {
      return await _cartDao.updateQuantity(id, currentQuantity - 1);
    }
    return 0;
  }

  // remove item from cart completely
  Future<int> removeCartItem(int id) async {
    return await _cartDao.deleteCartItem(id);
  }

  // empty the cart after checkout
  Future<int> clearCart(int userId) async {
    return await _cartDao.clearCartByUser(userId);
  }

  // calculate total price of everything in the cart
  double calculateTotal(List<CartItem> items) {
    double total = 0;
    for (var item in items) {
      total += item.price * item.quantity;
    }
    return total;
  }
}