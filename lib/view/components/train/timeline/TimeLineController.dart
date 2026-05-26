import 'package:app/data/model/object/StationObject.dart';
import 'package:app/view/components/train/timeline/cards/Station.dart';
import 'package:app/view/components/train/timeline/object/ParentStation.dart';
import 'package:flutter/cupertino.dart';

class TimeLineController {


  List<ParentStation> parentStationList = [];
  Map<String, Station> stationMap = {};

  final double GAP_BETWEEN_STATIONS_WITH_STOPS = 274;
  final double GAP_BETWEEN_STATIONS_WITH_NO_STOPS = 220;
  final double GAP_AFTER_THREE_DOTS = 54;

  double distanceFromStart = 90;



  void createHaltStationArray(List<StationObject> stationObjects, void Function(ParentStation) onThreeDotTap , void Function(ParentStation) onStationTap)
  {
    parentStationList.clear();
    stationMap.clear();

    for(int i = 0; i < stationObjects.length; i++)
    {
      StationObject currStation = stationObjects[i];

      if(currStation.isHalt == 1)
      {
        ParentStation parentStation = ParentStation();

        parentStationList.add(parentStation);
        parentStation.createHaltStationWidget(stationMap, currStation, onThreeDotTap, onStationTap);

      }else{
        //safety
        if(parentStationList.isEmpty)continue;

        ParentStation lastParentStation = parentStationList.last;
        lastParentStation.createSkipStationWidget(stationMap, currStation);
      }

    }

    calculateDistanceFromStart();
  }


  void updateDrawList(List<Widget> drawList)
  {
    //forgot it again, i should quit here (Android studio suggested "here")
    drawList.clear();

    for(ParentStation parentStation in parentStationList)
    {
      drawList.add(parentStation.haltStation);

      if(parentStation.hasIntermediateStations)
      {
        if(parentStation.isExpanded)
        {
          drawList.insertAll(drawList.length, parentStation.skipStationList);
        }else{
          drawList.add(parentStation.threeDots!);
        }

      }
    }

    calculateDistanceFromStart();
  }



  void calculateDistanceFromStart()
  {
    distanceFromStart = 90;

    for(int i = 0; i < parentStationList.length; i++)
    {
      ParentStation parentStation = parentStationList[i];
      parentStation.distanceFromStart = distanceFromStart;

      if(parentStation.hasIntermediateStations)
      {
        parentStation.expandedDistanceFromStart = (parentStation.skipStationList.length + 1) * GAP_BETWEEN_STATIONS_WITH_NO_STOPS;

        if(parentStation.isExpanded)
        {
          distanceFromStart += parentStation.expandedDistanceFromStart;
        }else{
          distanceFromStart += GAP_BETWEEN_STATIONS_WITH_STOPS;
        }

      }else{
        distanceFromStart += GAP_BETWEEN_STATIONS_WITH_NO_STOPS;
      }
    }
  }


  double updatePositionOfLiveTrainMarker(String currentStationAtCode)
  {
    //if is a halt station give the distance to halt station
    if(stationMap.containsKey(currentStationAtCode))
    {
      Station currentStationAt = stationMap[currentStationAtCode]!;
      ParentStation parent = currentStationAt.parentStation;

      return parent.getDistanceTillStation(currentStationAt);
    }

    //else return current distance
    return distanceFromStart;
  }

}