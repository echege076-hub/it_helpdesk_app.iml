import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DataHelper {
  // Unnamed constructor structure that allows standard instantiations
  static Database? _database;

  // Database Table and Column Configuration Constants
  static const String tableTickets = 'tickets';
  static const String columnId = 'id';
  static const String columnTitle = 'title';
  static const String columnDescription = 'description';

  // Initialize the database connection
  Future<Database> getDatabase() async {
    if (_database != null) return _database!;
    _database = await _initDB('helpdesk.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    // Create tickets table with 'status' column included
    await db.execute('''
      CREATE TABLE $tableTickets (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnTitle TEXT,
        $columnDescription TEXT,
        status TEXT DEFAULT 'Pending'
      )
    ''');

    // Create the users table
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    // Populate default technician account for testing
    await db.insert('users', {
      'email': 'admin@helpdesk.com',
      'password': 'admin123',
    });

    // Populate default client account for testing reporting
    await db.insert('users', {
      'email': 'client@helpdesk.com',
      'password': 'user123',
    });
  }

  // Wipes out the "checkUserLogin isn't defined" error
  Future<bool> checkUserLogin(String email, String password) async {
    final db = await getDatabase();
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return maps.isNotEmpty;
  }

  // CREATE: Insert a new ticket record
  Future<int> insertTicket(String title, String description) async {
    final db = await getDatabase();
    Map<String, dynamic> row = {
      columnTitle: title,
      columnDescription: description,
      'status': 'Pending',
    };
    return await db.insert(tableTickets, row);
  }

  // Database Query Function for Figma Summary Cards
  Future<int> getTicketCount(String status) async {
    final db = await getDatabase();
    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM $tableTickets WHERE status = ?',
      [status],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // Close database helper connection safely
  Future close() async {
    final db = await _database;
    if (db != null) {
      await db.close();
    }
  }
}