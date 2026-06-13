import '../database/db_helper.dart';
import '../models/cart_item.dart';

class CartDao {
  final dbHelper = DbHelper.instance;

  // INSERT
  Future<int> insertCartItem(CartItem item) async {
    final db = await dbHelper.database;
    return await db.insert('cart', item.toMap());
  }

  // SELECT by userId
  Future<List<CartItem>> getCartItemsByUser(int userId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'cart',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return result.map((map) => CartItem.fromMap(map)).toList();
  }

  // UPDATE quantity
  Future<int> updateQuantity(int id, int quantity) async {
    final db = await dbHelper.database;
    return await db.update(
      'cart',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE one item
  Future<int> deleteCartItem(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE all items for user
  Future<int> clearCartByUser(int userId) async {
    final db = await dbHelper.database;
    return await db.delete(
      'cart',
      where: 'userId = ?',
      whereArgs: [userId],
    );
  }
}