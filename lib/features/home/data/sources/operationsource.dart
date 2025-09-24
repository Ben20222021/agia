import 'package:sqflite/sqlite_api.dart';

class Operationsource {
  final Database db;
  Operationsource({required this.db});

  Future<void> addOperation(Map<String, dynamic> operation) async {
    try {
      await db.insert('operations', operation);
    } catch (e) {
      print(e.toString());
    }
  }

  Future<List<Map<String, dynamic>>> getAllOperations() async {
    return await db.query('operations');
  }

  Future<Map<String, dynamic>?> getOperationById(int id) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'operations',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> getOperationsByDate(DateTime date) async {
    final String dateString = date.toIso8601String().split('T').first;
    return await db.query(
      'operations',
      where: "date(date) = ?",
      whereArgs: [dateString],
    );
  }

  Future<List<Map<String, dynamic>>> getOperationsByMonth(int month) async {
    return await db.rawQuery(
      'SELECT * FROM operations WHERE strftime(\'%m\', date) = ?',
      [month.toString().padLeft(2, '0')],
    );
  }

  Future<void> updateOperation(int id, Map<String, dynamic> operation) async {
    await db.update('operations', operation, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteOperation(int id) async {
    await db.delete('operations', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteAllOperations() async {
    await db.delete('operations');
  }

  Future<List<Map<String, dynamic>>> getLastFiveOperations() async {
    return await db.query('operations', orderBy: 'date DESC', limit: 5);
  }

  Future<void> resetTable() async {
    await db.delete('operations'); // simple way to clear all data
  }
}
