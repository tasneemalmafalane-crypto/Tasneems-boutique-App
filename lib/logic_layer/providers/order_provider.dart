import 'package:flutter/material.dart';
import '../../data_layer/models/order.dart';
import '../../data_layer/repositories/order_repository.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository _repository = OrderRepository();

  List<Order> _orders = [];
  bool _isLoading = false;
  int _orderCount = 0;
  int _userId = 0;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  int get orderCount => _orderCount;

  // Kullanıcıyı ayarla
  void setUser(int userId) {
    _userId = userId;
    loadOrders();
  }

  // Kullanıcıyı temizle (logout)
  void clearUser() {
    _userId = 0;
    _orders = [];
    _orderCount = 0;
    notifyListeners();
  }

  // Siparişleri yükle
  Future<void> loadOrders() async {
    if (_userId == 0) return;
    _isLoading = true;
    notifyListeners();

    _orders = await _repository.getOrders(_userId);
    _orderCount = _orders.length;

    _isLoading = false;
    notifyListeners();
  }

  // Yeni sipariş ekle
  Future<void> addOrder({
    required double total,
    required String items,
    required String address,
    required String paymentMethod,
  }) async {
    final now = DateTime.now();
    final date =
        "${now.day} ${_getMonth(now.month)} ${now.year}";

    final order = Order(
      userId: _userId,
      items: items,
      total: total,
      address: address,
      paymentMethod: paymentMethod,
      status: "Processing",
      date: date,
    );

    await _repository.addOrder(order);
    await loadOrders();
  }

  // Ay ismini getir
  String _getMonth(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }
}