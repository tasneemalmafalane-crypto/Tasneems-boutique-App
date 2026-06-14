import '../database/db_helper.dart';
import '../models/product.dart';

class ProductDao {
  final dbHelper = DbHelper.instance;

  // add a new product to the database
  Future<int> insertProduct(Product product) async {
    final db = await dbHelper.database;
    return await db.insert('products', product.toMap());
  }

  // get all products used for home page / browsing
  Future<List<Product>> getAllProducts() async {
    final db = await dbHelper.database;
    final result = await db.query('products');
    return result.map((map) => Product.fromMap(map)).toList();
  }

  // get products that belong to a specific category
  Future<List<Product>> getProductsByCategory(String category) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'products',
      where: 'category = ?',
      whereArgs: [category],
    );
    return result.map((map) => Product.fromMap(map)).toList();
  }

  // update here product info price, name, image, etc
  Future<int> updateProduct(Product product) async {
    final db = await dbHelper.database;
    return await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  // remove a product from the database
  Future<int> deleteProduct(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}