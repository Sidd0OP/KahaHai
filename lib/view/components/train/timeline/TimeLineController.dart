import 'package:app/data/model/object/StationObject.dart';
import 'package:app/view/components/train/timeline/cards/Station.dart';
import 'package:app/view/components/train/timeline/object/HaltStation.dart';
import 'package:flutter/cupertino.dart';

class TimeLineController {


  List<HaltStation> haltStationList = [];
  Map<String, Station> stationMap = {};



  final int GAP_BETWEEN_STATIONS_WITH_STOPS = 274;
  final int GAP_BETWEEN_STATIONS_WITH_NO_STOPS = 120;
  final int GAP_AFTER_THREE_DOTS = 54;

  int distanceFromStart = 90;



  void createHaltStationArray(List<StationObject> stationObjects, void Function(HaltStation) onThreeDotTap , void Function(HaltStation) onStationTap)
  {

    for(int i = 0; i < stationObjects.length; i++)
    {
      StationObject currStation = stationObjects[i];

      if(currStation.isHalt == 1)
      {
        HaltStation haltStation = HaltStation();

        haltStationList.add(haltStation);
        haltStation.createHaltStationWidget(currStation, onThreeDotTap, onStationTap);

      }else{
        HaltStation lastHaltStation = haltStationList.last;
        lastHaltStation.createSkipStationWidget(currStation);
      }

    }

    calculateDistanceFromStart();
  }


  void updateDrawList(List<Widget> drawList)
  {
    //forgot it again, i should quit here (Android studio suggested "here")
    drawList.clear();

    for(HaltStation haltStation in haltStationList)
    {
      drawList.add(haltStation.haltStation);

      if(haltStation.hasIntermediateStations)
      {
        if(haltStation.isExpanded)
        {
          drawList.insertAll(drawList.length, haltStation.skipStationList);
        }else{
          drawList.add(haltStation.threeDots!);
        }

      }
    }

    calculateDistanceFromStart();
  }



  void calculateDistanceFromStart()
  {
    for(int i = 0; i < haltStationList.length; i++)
    {
      HaltStation haltStation = haltStationList[i];
      haltStation.distanceFromStart = distanceFromStart;

      if(haltStation.hasIntermediateStations)
      {
        haltStation.expandedDistanceFromStart = (haltStation.skipStationList.length + 1) * GAP_BETWEEN_STATIONS_WITH_NO_STOPS;

        if(haltStation.isExpanded)
        {
          distanceFromStart += haltStation.expandedDistanceFromStart;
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

    //if is a intermediate station give the distance of intermediate station if expanded
    //else give the relative in between distance


    //else return 90.0
    return 90.0;
  }




}