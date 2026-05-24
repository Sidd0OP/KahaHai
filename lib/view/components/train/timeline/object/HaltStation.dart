import 'package:app/data/model/object/StationObject.dart';
import 'package:app/view/components/train/timeline/cards/Station.dart';
import 'package:app/view/components/train/timeline/indicator/ThreeDots.dart';
import 'package:flutter/material.dart';

class HaltStation {

    bool hasIntermediateStations = false;
    bool isExpanded = false;

    late Station haltStation;
    List<Station> skipStationList = [];

    ThreeDots? threeDots;
    late void Function(HaltStation) onThreeDotTap;
    late void Function(HaltStation) onStationTap;

    int distanceFromStart = 0;
    int expandedDistanceFromStart = 0;


    final int GAP_BETWEEN_STATIONS = 220;

    void createHaltStationWidget(StationObject haltStationObject, void Function(HaltStation) onThreeDotTap , void Function(HaltStation) onStationTap)
    {
      this.onThreeDotTap = onThreeDotTap;
      this.onStationTap = onStationTap;
      haltStation = Station(stationObject: haltStationObject, haltStation: this , onTap: this.onStationTap);
    }

    void createSkipStationWidget(StationObject skipStationObject)
    {
      hasIntermediateStations = true;
      threeDots ??= ThreeDots(onTap: onThreeDotTap, haltStation: this);

      skipStationList.add(Station(stationObject: skipStationObject, haltStation: this, onTap: onStationTap));

    }

    int getDistanceBetweenIntermediateStations()
    {


      return 0;
    }



}