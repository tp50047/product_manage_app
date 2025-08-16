import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:csv/csv.dart';

class ExportService {
  static Future<String> exportCSV(List<Map<String, dynamic>> data, String fileName) async {
    List<List<dynamic>> rows = [];

    if (data.isNotEmpty) {
      rows.add(data.first.keys.toList()); // headers
      for (var row in data) {
        rows.add(row.values.toList());
      }
    }

    String csvData = const ListToCsvConverter().convert(rows);
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName.csv');
    await file.writeAsString(csvData);
    return file.path;
  }
}
