import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Singleton
  static final DatabaseHelper instance = DatabaseHelper._init();
  DatabaseHelper._init();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('app.db');
    return _database!;
  }

  // ------------ Initialize DB ------------
  Future<Database> _initDB(String filePath) async {
    final path = join(await getDatabasesPath(), filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // ------------ Create Tables ------------
  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
      password TEXT NOT NULL,
      userimage TEXT,
      bio TEXT,
      birthday TEXT,
      gender TEXT
    )
  ''');

    await db.execute('''
    CREATE TABLE userdata (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      user_id INTEGER NOT NULL,
      username TEXT NOT NULL,
      email TEXT NOT NULL UNIQUE,
      password TEXT NOT NULL,
      userimage TEXT,
      bio TEXT,
      birthday TEXT,
      gender TEXT,
      FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
    )
  ''');

    await db.execute('''
  CREATE TABLE favourites (
  hotel_key TEXT PRIMARY KEY,
  user_id INTEGER NOT NULL,
  hotel_json TEXT NOT NULL,
  createdAt TEXT,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
)
  ''');
  }

  // ------------ Insert ------------
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await instance.database;
    return await db.insert(table, data);
  }

  // ------------ Read All ------------
  Future<List<Map<String, dynamic>>> readAll(String table) async {
    final db = await instance.database;
    return await db.query(table, orderBy: "id DESC");
  }

  // ------------ Read One by ID ------------
  Future<Map<String, dynamic>?> readOne(String table, int id) async {
    final db = await instance.database;

    final result = await db.query(
      table,
      where: "id = ?",
      whereArgs: [id],
      limit: 1,
    );

    if (result.isNotEmpty) {
      return result.first;
    } else {
      return null;
    }
  }

  // ------------ Update ------------
  Future<int> update(String table, int id, Map<String, dynamic> data) async {
    final db = await instance.database;

    return await db.update(table, data, where: "id = ?", whereArgs: [id]);
  }

  // ------------ Delete ------------
  Future<int> delete(String table, int id) async {
    final db = await instance.database;

    return await db.delete(table, where: "id = ?", whereArgs: [id]);
  }

  // ------------ Delete All ------------
  Future<int> deleteAll(String table) async {
    final db = await instance.database;
    return await db.delete(table);
  }

  // ------------ Count Rows ------------
  Future<int> count(String table) async {
    final db = await instance.database;
    final result = await db.rawQuery("SELECT COUNT(*) FROM $table");

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // ------------ Close DB ------------
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
