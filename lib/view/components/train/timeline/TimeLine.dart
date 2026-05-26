import 'dart:collection';

import 'package:app/data/model/object/StationObject.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/timeline/TimeLineController.dart';
import 'package:app/view/components/train/timeline/indicator/LiveDot.dart';
import 'package:app/view/components/train/timeline/object/ParentStation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TimeLine extends StatefulWidget {
  final List<StationObject> stationObjects;
  final TrainObject train;

  const TimeLine({
    super.key,
    required this.stationObjects,
    required this.train,
  });

  @override
  State<TimeLine> createState() => _TimeLineState();
}

class _TimeLineState extends State<TimeLine> {
  final TimeLineController _timeLineController = TimeLineController();
  List<Widget> drawList = [];

  double liveTrainMarkerPosition = 90;
  String currentStation = "";

  void onThreeDotTap(ParentStation haltStation) {
    // print("Station Tapped ${haltStation.haltStation.stationObject.stationName}");
    haltStation.isExpanded = true;
    setState(() {
      _timeLineController.updateDrawList(drawList);
      liveTrainMarkerPosition = _timeLineController
          .updatePositionOfLiveTrainMarker(currentStation);
    });
  }

  void onStationTap(ParentStation haltStation) {
    // print("Station Tapped ${haltStation.haltStation.stationObject.stationName}");
    haltStation.isExpanded = false;
    setState(() {
      _timeLineController.updateDrawList(drawList);
      liveTrainMarkerPosition = _timeLineController
          .updatePositionOfLiveTrainMarker(currentStation);
    });
  }

  @override
  void initState() {
    super.initState();
    currentStation = widget.train.stationCode;


    _timeLineController.createHaltStationArray(
      widget.stationObjects,
      onThreeDotTap,
      onStationTap,
    );

    _timeLineController.updateDrawList(drawList);
    liveTrainMarkerPosition = _timeLineController.updatePositionOfLiveTrainMarker(currentStation);
  }

  @override
  void didUpdateWidget(TimeLine oldWidget) {
    super.didUpdateWidget(oldWidget);

    currentStation = widget.train.stationCode;
    print("Updated Station Code $currentStation");

    drawList.clear();
    _timeLineController.createHaltStationArray(
      widget.stationObjects,
      onThreeDotTap,
      onStationTap,
    );
    _timeLineController.updateDrawList(drawList);
    liveTrainMarkerPosition = _timeLineController.updatePositionOfLiveTrainMarker(currentStation);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    print("Draw Refreshed Data");
    return Padding(
      padding: EdgeInsetsGeometry.fromLTRB(0, 6, 0, 0),
      child: Stack(
        alignment: Alignment.centerLeft,

        children: [
          //timeline
          Positioned(
            top: 73.8,
            left: 93,
            right: 93,
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: context.tertiary,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),

          //stations
          Row(spacing: 20, children: drawList),

          //Live Train Marker
          Positioned(top: 72, left: liveTrainMarkerPosition, child: LiveDot()),
        ],
      ),
    );
  }
}
