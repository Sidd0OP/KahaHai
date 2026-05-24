import 'package:app/data/model/object/StationObject.dart';
import 'package:app/view/components/train/timeline/cards/Timing.dart';
import 'package:app/view/components/train/timeline/cards/Name.dart';
import 'package:app/view/components/train/timeline/indicator/Dot.dart';
import 'package:app/view/components/train/timeline/object/HaltStation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Station extends StatelessWidget {
  final StationObject stationObject;
  final HaltStation haltStation;
  final Function(HaltStation) onTap;

  const Station({
    super.key,
    required this.stationObject,
    required this.haltStation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        onTap(haltStation);
      },
      child: Container(
        // color: Colors.green,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Name(
              name: stationObject.stationName,
              isHalt: stationObject.isHalt,
              platform: stationObject.platform,
              delayDeparture: stationObject.delayDeparture,
            ),

            Dot(),

            Visibility(
              visible: true,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: Timing(
                scheduledArrival: stationObject.scheduledArrival,
                scheduledDeparture: stationObject.scheduledDeparture,
                actualArrival: stationObject.actualArrival,
                actualDeparture: stationObject.actualDeparture,
                delayDeparture: stationObject.delayDeparture,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
