import '../dao/order_dao.dart';
import '../models/order.dart';

class OrderRepository {
  final OrderDao _orderDao = OrderDao();

  // Sipariş ekle
  Future<int> addOrder(Order order) async {
    return await _orderDao.insertOrder(order);
  }

  // Kullanıcının siparişlerini getir
  Future<List<Order>> getOrders(int userId) async {
    return await _orderDao.getOrdersByUser(userId);
  }

  // Sipariş durumunu güncelle
  Future<int> updateStatus(int id, String status) async {
    return await _orderDao.updateOrderStatus(id, status);
  }

  // Siparişi sil
  Future<int> deleteOrder(int id) async {
    return await _orderDao.deleteOrder(id);
  }

  // Sipariş sayısını getir
  Future<int> getOrderCount(int userId) async {
    return await _orderDao.getOrderCount(userId);
  }
}