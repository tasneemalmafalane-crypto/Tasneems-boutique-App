import '../database/db_helper.dart';
import '../models/product.dart';

class ProductDao {
  final dbHelper = DbHelper.instance;

  // INSERT - add new product
  Future<int> insertProduct(Product product) async {
    final db = await dbHelper.database;
    return await db.insert('products', product.toMap());
  }

  // SELECT ALL - get all products
  Future<List<Product>> getAllProducts() async {
    final db = await dbHelper.database;
    final result = await db.query('products');
    return result.map((map) => Product.fromMap(map)).toList();
  }

  // SELECT BY CATEGORY - get products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'products',
      where: 'category = ?',
      whereArgs: [category],
    );
    return result.map((map) => Product.fromMap(map)).toList();
  }

  // UPDATE - update a product
  Future<int> updateProduct(Product product) async {
    final db = await dbHelper.database;
    return await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  // DELETE - delete a product
  Future<int> deleteProduct(int id) async {
    final db = await dbHelper.database;
    return await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}