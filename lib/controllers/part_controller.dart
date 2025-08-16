import 'package:get/get.dart';
import '../models/part_model.dart';
import '../services/db_service.dart';
import '../utils/notification_helper.dart';

class PartController extends GetxController {




  var parts = <Part>[].obs;

  Future<void> fetchParts() async {
    final db = await DBService.database;
    final data = await db.query('parts');
    parts.assignAll(data.map((e) => Part.fromMap(e)).toList());
  }

  Future<void> addPart(Part part) async {
    final db = await DBService.database;
    await db.insert('parts', part.toMap());
    fetchParts();
  }

  Future<void> updatePart(Part part) async {
    final db = await DBService.database;
    await db
        .update('parts', part.toMap(), where: 'id = ?', whereArgs: [part.id]);
    if (part.status == "Ready to Stock") {
      NotificationHelper.showNotification(
          "Part Ready", "${part.partName} is ready to stock");
    }
    fetchParts();
  }

  Future<void> deletePart(int id) async {
    final db = await DBService.database;
    await db.delete('parts', where: 'id = ?', whereArgs: [id]);
    fetchParts();
  }
}
