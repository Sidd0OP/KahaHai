import 'dart:collection';
import 'dart:convert';

import 'package:app/data/database/DatabaseLoader.dart';
import 'package:app/data/model/marker/StationMarker.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';

class StationRepo {


  Future<StationMarker?> getStationMarker(String stationCode) async
  {
    Database db = DatabaseLoader.trainDatabase;

    final List<Map<String, Object?>> result = await db.rawQuery(
      '''
        SELECT *
        FROM station_info
        WHERE station_code = ?
      ''',
      [stationCode],
    );

    if(result.isEmpty)return null;

    var stationMap = result[0];

    print("Source Destination $stationMap");

    StationMarker stationMarker = StationMarker(
      stationCode: stationMap['station_code'] as String,
      stationName: stationMap['station_name'] as String,
      lat: stationMap['lat'] as double,
      lng: stationMap['lng'] as double,
    );

    return stationMarker;

  }
}
