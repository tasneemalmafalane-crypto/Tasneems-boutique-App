class Product {
  final int? id;
  final String name;
  final double price;
  final String image;
  final String category; // clothes, bags and shoes

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
  });

  // convert to map so we can save it in sqlite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'category': category,
    };
  }

  // build a Product object from the data read from sqlite
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      image: map['image'],
      category: map['category'],
    );
  }
}