import '../database/db_helper.dart';
import '../models/order.dart';

class OrderDao {
  final dbHelper = DbHelper.instance;

  // INSERT - yeni sipariş ekle
  Future<int> insertOrder(Order order) async {
    final db = await dbHelper.database;
    return await db.insert('orders', order.toMap());
  }

  // SELECT - kullanıcının siparişlerini getir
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

  // UPDATE - sipariş durumunu güncelle
  Future<int> updateOrderStatus(int id, String status) async {
    final db = await dbHelper.database;
    return await db.update(
      'orders',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE - siparişi sil
  Future<int> deleteOrder(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // COUNT - kullanıcının sipariş sayısı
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