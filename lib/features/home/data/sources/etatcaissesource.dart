import 'package:abouldcoffre/features/home/data/models/etatcaissemodel.dart';
import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:sqflite/sqflite.dart';

class EtatCaisseSource {
  final Database db;
  EtatCaisseSource({required this.db});

  Future<void> addEtatCaisse(Map<String, dynamic> etatCaisse) async {
    try {
      await db.insert('etatcaisses', etatCaisse);
      print("alloh");
    } catch (e) {
      print(e.toString());
    }
  }

  Future<List<Etatcaisse>> getAllEtatCaisses() async {
    return await db
        .query('etatcaisses')
        .then(
          (maps) => maps.map((map) => Etatcaissemodel.fromMap(map)).toList(),
        );
  }

  Future<Etatcaisse?> getEtatCaisseById(int id) async {
    final List<Etatcaisse> maps = await db
        .query('etatcaisses', where: 'id = ?', whereArgs: [id])
        .then(
          (maps) => maps.map((map) => Etatcaissemodel.fromMap(map)).toList(),
        );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<List<Etatcaisse>> getEtatCaissesByDate(DateTime date) async {
    final String dateString = date.toIso8601String().split('T').first;
    return await db
        .query('etatcaisses', where: "date(date) = ?", whereArgs: [dateString])
        .then(
          (maps) => maps.map((map) => Etatcaissemodel.fromMap(map)).toList(),
        );
  }

  Future<List<Etatcaisse>> getEtatCaissesByMonth(int month) async {
    return await db
        .rawQuery(
          'SELECT * FROM etatcaisses WHERE strftime(\'%m\', date) = ?',
          [month.toString().padLeft(2, '0')],
        )
        .then(
          (maps) => maps.map((map) => Etatcaissemodel.fromMap(map)).toList(),
        );
  }

  Future<void> updateEtatCaisse(int id, Map<String, dynamic> etatCaisse) async {
    await db.update(
      'etatcaisses',
      etatCaisse,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteEtatCaisse(int id) async {
    await db.delete('etatcaisses', where: 'id = ?', whereArgs: [id]);
  }

  Future<Etatcaisse?> getLastEtatCaisse() async {
    final List<Etatcaisse> maps = await db
        .query('etatcaisses', orderBy: 'id DESC', limit: 1)
        .then(
          (maps) => maps.map((map) => Etatcaissemodel.fromMap(map)).toList(),
        );
    if (maps.isNotEmpty) {
      print(maps.first.id);
      return maps.first;
    }
    return null;
  }

  Future<void> resetTable() async {
    await db.delete('etatcaisses'); // simple way to clear all data
  }
}
