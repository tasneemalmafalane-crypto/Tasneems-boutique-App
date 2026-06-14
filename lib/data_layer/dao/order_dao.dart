import '../database/db_helper.dart';
import '../models/order.dart';

class OrderDao {
  final dbHelper = DbHelper.instance;

  // add a new order after checkout
  Future<int> insertOrder(Order order) async {
    final db = await dbHelper.database;
    return await db.insert('orders', order.toMap());
  }

  // get all orders for a user newest first
  Future<List<Order>> getOrdersByUser(int userId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'orders',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'id DESC',
    );
    return result.map((map) => Order.fromMap(map)).toList();
  }


  // update order status pending, completed, cancelled, etc
  Future<int> updateOrderStatus(int id, String status) async {
    final db = await dbHelper.database;
    return await db.update(
      'orders',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // delete an order
  Future<int> deleteOrder(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }


  // get how many orders a user has placed
  Future<int> getOrderCount(int userId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'orders',
      where: 'userId = ?',
      whereArgs: [userId],
    );
    return result.length;
  }
}