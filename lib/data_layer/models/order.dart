class Order {
  final int? id;
  final int userId;
  final String items;
  final double total;
  final String address;
  final String paymentMethod;
  final String status;
  final String date;

  Order({
    this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.address,
    required this.paymentMethod,
    required this.status,
    required this.date,
  });

  // convert to map to save in sqlite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'items': items,
      'total': total,
      'address': address,
      'paymentMethod': paymentMethod,
      'status': status,
      'date': date,
    };
  }

  // build an Order object from the data read from sqlite
  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'],
      userId: map['userId'],
      items: map['items'],
      total: map['total'],
      address: map['address'],
      paymentMethod: map['paymentMethod'],
      status: map['status'],
      date: map['date'],
    );
  }
}