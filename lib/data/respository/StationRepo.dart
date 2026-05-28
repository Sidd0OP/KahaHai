import 'dart:collection';
import 'dart:convert';

import 'package:app/data/database/DatabaseLoader.dart';
import 'package:app/data/model/marker/StationMarker.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';

class StationRepo {

  bool loadedStations = false;
  final Map<String, StationMarker> stationMarkerMap = {};

  //private constructor
  StationRepo()
  {

  }


  Future<void> _loadJson() async {
    final jsonString = await rootBundle.loadString('assets/data/stations.json');

    List<dynamic> jsonList = jsonDecode(jsonString);

    StationMarker model;

    for (var jsonObject in jsonList) {
      //duct tape code
      if (jsonObject == null) continue;

      model = StationMarker.fromJson(jsonObject as Map<String, dynamic>);
      stationMarkerMap[model.stationCode] = model;
    }

    loadedStations = true;
  }

  // it helps
  Future<StationMarker?> getStationMarker(String stationCode) async
  {
    // Database db = DatabaseLoader.trainDatabase;
    //
    // final List<Map<String, Object?>> resutl = await db.rawQuery(
    //     'select * from train_info t where t.train_name like %$searchString%'
    // );
    //
    // print(resutl);

  }
}
