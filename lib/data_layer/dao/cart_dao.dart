import '../database/db_helper.dart';
import '../models/cart_item.dart';

class CartDao {
  final dbHelper = DbHelper.instance;
  // add a new item to the cart
  Future<int> insertCartItem(CartItem item) async {
    final db = await dbHelper.database;
    return await db.insert('cart', item.toMap());
  }


  // get all cart items for a specific user
  Future<List<CartItem>> getCartItemsByUser(int userId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'cart',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return result.map((map) => CartItem.fromMap(map)).toList();
  }


  // update the quantity of an item when user changes it in cart
  Future<int> updateQuantity(int id, int quantity) async {
    final db = await dbHelper.database;
    return await db.update(
      'cart',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // remove a single item from the cart
  Future<int> deleteCartItem(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // clear the whole cart for a user after checkout for example
  Future<int> clearCartByUser(int userId) async {
    final db = await dbHelper.database;
    return await db.delete(
      'cart',
      where: 'userId = ?',
      whereArgs: [userId],
    );
  }
}