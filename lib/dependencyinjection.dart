import 'package:sqflite/sqflite.dart';

Future<Database> init() async {
  final db = await openDatabase(
    'abouldcoffre2.db',
    version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE etatcaisses (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          date TEXT,
          montantTotal REAL,
          montantCash REAL
        )
      ''');
      await db.execute('''
        CREATE TABLE operations (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          type TEXT,
          montant REAL,
          date TEXT,
          description TEXT,
          mode TEXT
        )
      ''');
    },
  );
  return db;
}

class DatabaseProvider {
  static final DatabaseProvider instance = DatabaseProvider._init();
  static Database? _database;

  DatabaseProvider._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await init();
    return _database!;
  }
}
