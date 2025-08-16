import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
  // Create tables
  await db.execute('''
    CREATE TABLE products(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      category TEXT,
      price REAL,
      description TEXT,
      status TEXT,
      imagePath TEXT
    )
  ''');

  await db.execute('''
    CREATE TABLE orders(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      customerName TEXT,
      contact TEXT,
      productId INTEGER,
      problemDescription TEXT,
      assignedTechnician TEXT,
      estimatedDelivery TEXT,
      status TEXT
    )
  ''');

  await db.execute('''
    CREATE TABLE parts(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      partName TEXT,
      productId INTEGER,
      quantity INTEGER,
      status TEXT
    )
  ''');

  // ---------- Dummy Products ----------
  await db.insert("products", {
    'name': "Smartphone",
    'category': "Electronics",
    'price': 15999,
    'description': "Latest Android smartphone",
    'status': "Available",
    'imagePath': null
  });
  await db.insert("products", {
    'name': "Laptop",
    'category': "Electronics",
    'price': 55999,
    'description': "High performance laptop",
    'status': "Available",
    'imagePath': null
  });
  await db.insert("products", {
    'name': "Smartwatch",
    'category': "Wearables",
    'price': 4999,
    'description': "Fitness tracking smartwatch",
    'status': "Out of Stock",
    'imagePath': null
  });
  await db.insert("products", {
    'name': "Bluetooth Speaker",
    'category': "Accessories",
    'price': 2999,
    'description': "Portable speaker with deep bass",
    'status': "Available",
    'imagePath': null
  });
  await db.insert("products", {
    'name': "Tablet",
    'category': "Electronics",
    'price': 20999,
    'description': "10-inch Android tablet",
    'status': "Available",
    'imagePath': null
  });

  // ---------- Dummy Orders ----------
  await db.insert("orders", {
    'customerName': "Ravi Patel",
    'contact': "9876543210",
    'productId': 1,
    'problemDescription': "Screen cracked",
    'assignedTechnician': "Rahul",
    'estimatedDelivery': "2025-08-20",
    'status': "Pending"
  });
  await db.insert("orders", {
    'customerName': "Neha Shah",
    'contact': "9123456780",
    'productId': 2,
    'problemDescription': "Battery replacement",
    'assignedTechnician': "Vikas",
    'estimatedDelivery': "2025-08-22",
    'status': "In Progress"
  });
  await db.insert("orders", {
    'customerName': "Amit Mehta",
    'contact': "9812312312",
    'productId': 3,
    'problemDescription': "Not charging",
    'assignedTechnician': "Karan",
    'estimatedDelivery': "2025-08-25",
    'status': "Completed"
  });
  await db.insert("orders", {
    'customerName': "Priya Desai",
    'contact': "9988776655",
    'productId': 4,
    'problemDescription': "Speaker not working",
    'assignedTechnician': "Rohit",
    'estimatedDelivery': "2025-08-23",
    'status': "Pending"
  });

  // ---------- Dummy Parts ----------
  await db.insert("parts", {
    'partName': "Display Screen",
    'productId': 1,
    'quantity': 5,
    'status': "Available"
  });
  await db.insert("parts", {
    'partName': "Laptop Battery",
    'productId': 2,
    'quantity': 3,
    'status': "Low Stock"
  });
  await db.insert("parts", {
    'partName': "Watch Strap",
    'productId': 3,
    'quantity': 10,
    'status': "Available"
  });
  await db.insert("parts", {
    'partName': "Speaker Grill",
    'productId': 4,
    'quantity': 8,
    'status': "Available"
  });
  await db.insert("parts", {
    'partName': "Tablet Charger",
    'productId': 5,
    'quantity': 2,
    'status': "Low Stock"
  });
}
,
    );
  }
}
