import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/prediction_model.dart';

class DBService {
  static const _dbName = 'predictions.db';
  static const _dbVersion = 1;
  static const _table = 'prediction';

  Database? _db;

  Future<void> init() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _dbName);

    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE $_table (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          soilType TEXT,
          rainfall REAL,
          temperature REAL,
          fertilizer REAL,
          cropType TEXT,
          predictedYield REAL,
          timestamp TEXT
        );
        ''');
      },
    );
  }

  Future<int> insertPrediction(Prediction p) async {
    final db = _db!;
    return await db.insert(_table, p.toMap());
  }

  Future<List<Prediction>> getAll() async {
    final db = _db!;
    final rows = await db.query(_table, orderBy: 'id DESC');
    return rows.map((r) => Prediction.fromMap(r)).toList();
  }

  Future<void> close() async {
    await _db?.close();
  }
}
