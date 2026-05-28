import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseLoader {

  static late Database trainDatabase;

  static Future<void> loadDatabase() async
  {
    //android file path for db storage
    String dbPath = await getDatabasesPath();
    //will find my db
    String path = join(dbPath, "train_db_final.db");

    bool exists = await databaseExists(path);

    //save db from assets on device
    if (!exists)
    {
      await Directory(dirname(path)).create(recursive: true);

      // Load DB from assets
      ByteData data = await rootBundle.load("assets/db/train_db_final.db");

      List<int> bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );

      await File(path).writeAsBytes(bytes, flush: true);
    }

    trainDatabase = await openDatabase(path);
  }

}
