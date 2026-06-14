import '../dao/order_dao.dart';
import '../models/order.dart';

class OrderRepository {
  final OrderDao _orderDao = OrderDao();

  // place a new order
  Future<int> addOrder(Order order) async {
    return await _orderDao.insertOrder(order);
  }

  // get all orders for this user
  Future<List<Order>> getOrders(int userId) async {
    return await _orderDao.getOrdersByUser(userId);
  }

  // update order status like  pending  completed
  Future<int> updateStatus(int id, String status) async {
    return await _orderDao.updateOrderStatus(id, status);
  }

  // delete an order
  Future<int> deleteOrder(int id) async {
    return await _orderDao.deleteOrder(id);
  }

  // get total number of orders for this user
  Future<int> getOrderCount(int userId) async {
    return await _orderDao.getOrderCount(userId);
  }
}