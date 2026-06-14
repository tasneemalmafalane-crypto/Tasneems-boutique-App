class CartItem {
  final int? id;
  final int userId;
  final int productId;
  final String name;
  final double price;
  final String image;
  final String? size;
  int quantity;

  CartItem({
    this.id,
    required this.userId,
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    this.size,
    this.quantity = 1,
  });

  // convert to map so we can save it in sqlite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'productId': productId,
      'name': name,
      'price': price,
      'image': image,
      'size': size,
      'quantity': quantity,
    };
  }

  // build a CartItem back from the data we read from sqlite
  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      userId: map['userId'],
      productId: map['productId'],
      name: map['name'],
      price: map['price'],
      image: map['image'],
      size: map['size'],
      quantity: map['quantity'],
    );
  }
}