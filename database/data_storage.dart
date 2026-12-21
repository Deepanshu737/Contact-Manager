import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:contact_manager/blueprint.dart';

class DataStorage {
  DataStorage._();
  static final DataStorage instance = DataStorage._();
  Database? _db;

  Future<Database> get database async {
    _db ??= await openDatabase(
      join(await getDatabasesPath(), 'contacts.db'),
      version: 1,
      onCreate: (db, version) => db.execute(
        'CREATE TABLE contacts('
        'id INTEGER PRIMARY KEY AUTOINCREMENT, '
        'name TEXT NOT NULL, '
        'number TEXT NOT NULL)',
      ),
    );
    return _db!;
  }

  Future<List<Blueprint>> getAll() async {
    final db = await database;
    final rows = await db.query('contacts', orderBy: 'name COLLATE NOCASE');
    return rows.map(Blueprint.fromMap).toList();
  }

  Future<int> insert(Blueprint c) async {
    final db = await database;
    return db.insert('contacts', c.toMap()..remove('id'));
  }

  Future<int> update(Blueprint c) async {
    final db = await database;
    return db.update('contacts', c.toMap(),
        where: 'id = ?', whereArgs: [c.id]);
  }

  Future<int> delete(int id) async {
    final db = await database;
    return db.delete('contacts', where: 'id = ?', whereArgs: [id]);
  }
}
