import 'dart:io';
import 'package:local_database/Model/model.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHandler2 {
  Database? _database;

  Future<Database?> get database1 async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, "database.db");

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
           CREATE TABLE DatabaseTable(
           id INTEGER PRIMARY KEY,
           name TEXT,
           age INTEGER
           ''');
      },
    );
    return _database;
  }

  Future<int> insertData(ModelClass modelclass) async {
    Database? db = await database1;
    return await db!.insert("DatabaseTable", modelclass.toMap());
  }

  Future<List<ModelClass>> readData() async {
    Database? db = await database1;
    final list = await db!.query("DatabaseTable");
    return list.map((e) => ModelClass.fromMap(e)).toList();
  }

  Future<int> deleteData(int id) async {
    Database? db = await database1;

    return await db!.delete("DatabaseTable", where: 'id=?', whereArgs: [id]);
  }

  Future<int> updateData(ModelClass modelClass) async {
    Database? db = await database1;

    return await db!.update(
      "DatabaseTable",
      modelClass.toMap(),
      where: 'id=?',
      whereArgs: [modelClass.id],
    );
  }
}
