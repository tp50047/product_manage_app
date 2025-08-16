import 'package:get/get.dart';
import 'package:manage_product_new/utils/notification_helper.dart';
import '../models/product_model.dart';
import '../services/db_service.dart';

class ProductController extends GetxController {




  var products = <Product>[].obs;

  Future<void> fetchProducts() async {
    final db = await DBService.database;
    final data = await db.query('products');
    products.assignAll(data.map((e) => Product.fromMap(e)).toList());
  }

  Future<void> addProduct(Product product) async {
    final db = await DBService.database;
    await db.insert('products', product.toMap());

    fetchProducts();

    // ✅ Show notification
    await NotificationHelper.showNotification(
      "Product Added",
      "${product.name} has been added successfully!",
    );
  }

  Future<void> updateProduct(Product product) async {
    final db = await DBService.database;
    await db.update('products', product.toMap(),
        where: 'id = ?', whereArgs: [product.id]);
    fetchProducts();
  }

  Future<void> deleteProduct(int id) async {
    final db = await DBService.database;
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
    fetchProducts();
  }
}
