import 'package:get/get.dart';
import '../models/order_model.dart';
import '../services/db_service.dart';

class OrderController extends GetxController {



  
  var orders = <RepairOrder>[].obs;

  Future<void> fetchOrders() async {
    final db = await DBService.database;
    final data = await db.query('orders');
    orders.assignAll(data.map((e) => RepairOrder.fromMap(e)).toList());
  }

  Future<void> addOrder(RepairOrder order) async {
    final db = await DBService.database;
    await db.insert('orders', order.toMap());
    fetchOrders();
  }

  Future<void> updateOrder(RepairOrder order) async {
    final db = await DBService.database;
    await db.update('orders', order.toMap(), where: 'id = ?', whereArgs: [order.id]);
    fetchOrders();
  }

  Future<void> deleteOrder(int id) async {
    final db = await DBService.database;
    await db.delete('orders', where: 'id = ?', whereArgs: [id]);
    fetchOrders();
  }
}
