import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/food_item.dart';
import '../models/food_order.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('food_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // If running on desktop (Windows, Linux, macOS), initialize sqflite ffi
    if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Table for Food Orders (Task 4 & Section D)
    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        item_name TEXT NOT NULL,
        quantity INTEGER NOT NULL
      )
    ''');

    // Table for Bookmarks (Section C Mini Capstone)
    await db.execute('''
      CREATE TABLE bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        item_id TEXT UNIQUE NOT NULL,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT NOT NULL
      )
    ''');
  }

  // --- ORDER OPERATIONS (Task 4 & Section D) ---

  Future<int> insertOrder(FoodOrder order) async {
    final db = await instance.database;
    return await db.insert('orders', order.toMap());
  }

  Future<List<FoodOrder>> getOrders() async {
    final db = await instance.database;
    final maps = await db.query('orders', orderBy: 'id DESC');
    return maps.map((map) => FoodOrder.fromMap(map)).toList();
  }

  Future<int> deleteOrder(int id) async {
    final db = await instance.database;
    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> updateOrderQuantity(int id, int newQuantity) async {
    final db = await instance.database;
    return await db.update(
      'orders',
      {'quantity': newQuantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Seed check for Section D (only inserts on initial launch if empty)
  Future<void> seedInitialOrdersIfEmpty() async {
    final db = await instance.database;
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM orders'),
    );
    if (count == 0) {
      await insertOrder(const FoodOrder(itemName: 'Margherita Pizza', quantity: 2));
      await insertOrder(const FoodOrder(itemName: 'Cheeseburger Combo', quantity: 1));
      await insertOrder(const FoodOrder(itemName: 'Iced Matcha Latte', quantity: 3));
    }
  }

  // --- BOOKMARK OPERATIONS (Section C Mini Capstone) ---

  Future<int> insertBookmark(FoodItem item) async {
    final db = await instance.database;
    return await db.insert(
      'bookmarks',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> deleteBookmark(String itemId) async {
    final db = await instance.database;
    return await db.delete(
      'bookmarks',
      where: 'item_id = ?',
      whereArgs: [itemId],
    );
  }

  Future<List<FoodItem>> getBookmarks() async {
    final db = await instance.database;
    final maps = await db.query('bookmarks', orderBy: 'id DESC');
    return maps.map((map) => FoodItem.fromMap(map)).toList();
  }

  Future<bool> isBookmarked(String itemId) async {
    final db = await instance.database;
    final maps = await db.query(
      'bookmarks',
      where: 'item_id = ?',
      whereArgs: [itemId],
    );
    return maps.isNotEmpty;
  }
}
