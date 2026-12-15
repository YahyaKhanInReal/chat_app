import 'package:chat_app/data/models/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDbService {
  LocalDbService._();

  static final LocalDbService instance = LocalDbService._();

  static const String _dbname = 'chat_app.db';
  static const String _tableName = 'users';

  Database? _db;
   ///Create Database
  Future<Database> get database async {
    return _db ??= await openDatabase(
      join(await getDatabasesPath(), _dbname),
      version: 1,
      onCreate: (db, version) => db.execute('''
        CREATE TABLE $_tableName(
          uid TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          email TEXT NOT NULL,
          isOnline INTEGER NOT NULL,
          createdAt INTEGER NOT NULL,
          lastSeen INTEGER NOT NULL
        )
        '''),
    );
  }

  ///Store Data
  Future<void> saveUser(UserModel model) async {
    final db = await database;
    final map = model.toMap();

    map['isOnline'] = model.isOnline ? 1 : 0;
    db.transaction((txn) async {
      txn.delete(_tableName);
      txn.insert(_tableName, map);
    });
  }
}
