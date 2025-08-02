import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHandler {
  Database? _database;

  Future<Database?> get database async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, "mydatabase.db");
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute(
            '''
           CREATE TABLE DatabaseTable(
           id INTEGER PRIMARY KEY,
           name TEXT,
           age INTEGER
           '''
        );
      },
    );
    return _database;
  }

  insertData(int id, String name, int age) async {
    Database? db = await database;
    Map<String, Object?> map = {
      'id': id,
      "name": name,
      "age": age,
    };
    await db!.insert("DatabaseTable", map);
  }

  readData() async {
    Database? db = await database;
    final list = await db!.query("DatabaseTable");
    return list;
  }

  deleteData(int id) async {
    Database? db = await database;

    await db!.delete("DatabaseTable", where: 'id=?', whereArgs: [id]);
  }

  updatedData(int id, Map<String, Object?> data) async {
    Database? db = await database;
    await db!.update("DatabaseTable", data, where: 'id =?', whereArgs: [id]);
  }
}
