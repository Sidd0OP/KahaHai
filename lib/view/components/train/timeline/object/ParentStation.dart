import 'package:app/data/model/object/StationObject.dart';
import 'package:app/view/components/train/timeline/cards/Station.dart';
import 'package:app/view/components/train/timeline/indicator/ThreeDots.dart';
import 'package:flutter/material.dart';

class ParentStation {

    bool hasIntermediateStations = false;
    bool isExpanded = false;


    late Station haltStation;
    List<Station> skipStationList = [];
    Map<Station, int> skipStationMap = {};
    int skipStationIndex = 0;


    ThreeDots? threeDots;
    late void Function(ParentStation) onThreeDotTap;
    late void Function(ParentStation) onStationTap;


    double distanceFromStart = 0;
    double expandedDistanceFromStart = 0;
    double nonExpandedGapForEachStation = 0;


    final double GAP_BETWEEN_STATIONS = 220;

    void createHaltStationWidget(Map<String, Station> stationMap, StationObject haltStationObject, void Function(ParentStation) onThreeDotTap , void Function(ParentStation) onStationTap)
    {
      this.onThreeDotTap = onThreeDotTap;
      this.onStationTap = onStationTap;

      haltStation = Station(stationObject: haltStationObject, parentStation: this , onTap: this.onStationTap);
      stationMap[haltStationObject.stationCode] = haltStation;
    }

    void createSkipStationWidget(Map<String, Station> stationMap, StationObject skipStationObject)
    {
      hasIntermediateStations = true;
      threeDots ??= ThreeDots(onTap: onThreeDotTap, haltStation: this);

      Station skipStation = Station(stationObject: skipStationObject, parentStation: this, onTap: onStationTap);
      stationMap[skipStationObject.stationCode] = skipStation;
      skipStationList.add(skipStation);
      skipStationMap[skipStation] = skipStationIndex;
      skipStationIndex++;

      nonExpandedGapForEachStation = GAP_BETWEEN_STATIONS/(skipStationList.length + 1);
    }

    double getDistanceTillStation(Station station)
    {

      if(station == haltStation)return distanceFromStart;


      int index = skipStationMap[station]!;

      if(isExpanded)
      {
          return distanceFromStart + ((index + 2) * GAP_BETWEEN_STATIONS);
      }

      // return distanceFromStart + (nonExpandedGapForEachStation * (index + 1));
      return distanceFromStart;
    }



}