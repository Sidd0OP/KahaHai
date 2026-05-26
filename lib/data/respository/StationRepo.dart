import 'dart:collection';
import 'dart:convert';

import 'package:app/data/database/DbLoader.dart';
import 'package:app/data/model/marker/StationMarker.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';

class StationRepo {


  late final Database db;
  bool loadedStations =  false;

  final Map<String , StationMarker> stationMarkerMap = {};

  //noice finally java
  StationRepo() {
    _loadJson();
  }

  Future<void> _loadJson() async {

    final jsonString = await rootBundle.loadString('assets/data/stations.json');

    List<dynamic> jsonList = jsonDecode(jsonString);

    StationMarker model;

    for (var jsonObject in jsonList)
    {
      //duct tape code
      if(jsonObject == null)continue;

      model = StationMarker.fromJson(jsonObject as Map<String, dynamic>);
      stationMarkerMap[model.stationCode] = model;
    }

    loadedStations = true;

  }

                      // it helps
  StationMarker? getStationMarkerFromStationCode(String stationCode)
  {
    if(!loadedStations)return null;
    return stationMarkerMap[stationCode];
  }




}
