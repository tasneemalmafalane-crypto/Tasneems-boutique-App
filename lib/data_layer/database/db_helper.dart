import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  // singleton so we only have one instance of the db across the app
  static final DbHelper instance = DbHelper._init();
  static Database? _database;

  DbHelper._init();
  // returns the existing db connection or creates it if not opened yet
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('boutique.db');
    return _database!;
  }

  // creates all tables for a fresh instal
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    // products table all items shown in the app
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    // products table  all items shown in the app
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        image TEXT NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    // Cart table with userId here
    await db.execute('''
      CREATE TABLE cart (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        productId INTEGER NOT NULL,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        image TEXT NOT NULL,
        size TEXT,
        quantity INTEGER NOT NULL DEFAULT 1
      )
    ''');

    // Orders table here
    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        items TEXT NOT NULL,
        total REAL NOT NULL,
        address TEXT NOT NULL,
        paymentMethod TEXT NOT NULL,
        status TEXT NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }
  // handles db migrations when version number increases
  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    //  recreate cart table (schema changed)
    if (oldVersion < 2) {
      await db.execute('DROP TABLE IF EXISTS cart');
      await db.execute('''
        CREATE TABLE cart (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          userId INTEGER NOT NULL,
          productId INTEGER NOT NULL,
          name TEXT NOT NULL,
          price REAL NOT NULL,
          image TEXT NOT NULL,
          size TEXT,
          quantity INTEGER NOT NULL DEFAULT 1
        )
      ''');
    }
    //  add orders table for users updating from older versions
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS orders (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          userId INTEGER NOT NULL,
          items TEXT NOT NULL,
          total REAL NOT NULL,
          address TEXT NOT NULL,
          paymentMethod TEXT NOT NULL,
          status TEXT NOT NULL,
          date TEXT NOT NULL
        )
      ''');
    }
  }
  // close db connection when app is done with it
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}