import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  static Future<void> createUpdatedAtTrigger(
    Database db,
    String tableName,
  ) async {
    await db.execute('''
    CREATE TRIGGER update_${tableName}_updated_at
    AFTER UPDATE ON $tableName
    FOR EACH ROW
    BEGIN
      UPDATE $tableName
      SET updated_at = CURRENT_TIMESTAMP
      WHERE id = OLD.id;
    END;
  ''');
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'kasir.db');

    return openDatabase(
      path,
      version: 1,

      // Aktifkan Foreign Key
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },

      onCreate: (db, version) async {
        // 1. Products
        await db.execute('''
        CREATE TABLE products (
          id TEXT PRIMARY KEY,
          image_path TEXT NOT NULL,
          name TEXT NOT NULL,
          price INTEGER NOT NULL,
          notes TEXT,
          created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
          updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
        )
      ''');

        // 2. Transactions
        await db.execute('''
        CREATE TABLE transactions (
          id TEXT PRIMARY KEY,
          quantity INTEGER NOT NULL,
          price INTEGER NOT NULL,
          created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
          updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
        )
      ''');

        // 3. Transaction Items
        await db.execute('''
        CREATE TABLE transaction_items (
          id TEXT PRIMARY KEY,

          transaction_id TEXT NOT NULL,
          product_id TEXT,

          product_name TEXT NOT NULL,
          quantity INTEGER NOT NULL,
          price INTEGER NOT NULL,

          created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
          updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

          FOREIGN KEY (transaction_id)
            REFERENCES transactions(id)
            ON DELETE CASCADE,

          FOREIGN KEY (product_id)
            REFERENCES products(id)
            ON DELETE SET NULL
        )
      ''');

        // Trigger updated_at
        await createUpdatedAtTrigger(db, 'transactions');
        await createUpdatedAtTrigger(db, 'products');
        await createUpdatedAtTrigger(db, 'transaction_items');
      },
    );
  }
}
