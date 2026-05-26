import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbLoader {
  static Database? _database;

  Future<Database> _loadDatabase() async
  {
    //android file path for db storage
    String dbPath = await getDatabasesPath();
    //will find my db
    String path = join(dbPath, "train_v1.db");

    bool exists = await databaseExists(path);

    //save db from assets on device
    if (!exists) {
      await Directory(dirname(path)).create(recursive: true);

      // Load DB from assets
      ByteData data = await rootBundle.load("assets/db/app.db");

      List<int> bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );

      await File(path).writeAsBytes(bytes, flush: true);
    }

    return await openDatabase(path);
  }


  Future<Database> get database async
  {
    if (_database != null)
    {
      return _database!;
    }

    _database = await _loadDatabase();

    return _database!;
  }
}
