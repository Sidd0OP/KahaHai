import 'dart:ffi';

import 'package:app/data/model/object/StationObject.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/view/AppTheme.dart';

import 'package:app/view/components/train/timeline/TimeLine.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'Heading.dart';
import 'Ticket.dart';

class TrainInfoLarge extends StatefulWidget {

  final TrainObject train;
  final List<StationObject> stations;

  final VoidCallback onTapCallback;
  final VoidCallback onCancelCallback;

  const TrainInfoLarge({
    super.key,
    required this.train,
    required this.stations,
    required this.onTapCallback,
    required this.onCancelCallback,
  });

  @override
  State<TrainInfoLarge> createState() => _TrainInfoLargeState();
}

class _TrainInfoLargeState extends State<TrainInfoLarge> {
  // final TrainRepo _trainRepo = TrainRepo();

  //required for refresh icon animation
  double turns = 0;

  void onTicketTapCallback() => widget.onTapCallback();

  Future<void> refreshTrainInfo() async {
    await TrainRepo.updateLiveJourneyData(widget.train, widget.stations);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final String trainName = widget.train.trainName;
    final String trainNumber = widget.train.trainNumber;

    final String sourceStationCode = widget.train.sourceStationCode;
    final String destinationStationCode = widget.train.destinationStationCode;

    //temporary
    final String departure = widget.stations[0].scheduledDeparture;
    final String arrival = widget.stations.last.scheduledArrival;

    double _startY = 0;

    return SafeArea(
      bottom: true,
      child: GestureDetector(
        onVerticalDragStart: (details) {
          _startY = details.globalPosition.dy;
        },
        onVerticalDragUpdate: (details) {
          if (details.delta.dy > 0) {
            widget.onTapCallback();
          }
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(0, 20, 0, 0),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(60),
              topRight: Radius.circular(60),
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,

            spacing: 14,

            children: [
              //header
              // Give data from Train Dao....
              Stack(
                alignment: Alignment.center,
                children: [
                  // side widgets
                  Padding(
                    padding: EdgeInsets.fromLTRB(40, 0, 32, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            widget.onCancelCallback();
                          },
                          icon: SvgPicture.asset(
                            'assets/svg/cross.svg',
                            width: 20,
                            height: 20,
                            colorFilter: const ColorFilter.mode(
                              Colors.black,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),

                        Spacer(),

                        //refresh button
                        IconButton(
                          onPressed: () async {
                            //create refresh mechanism, update live data
                            await refreshTrainInfo();
                            setState(() {
                              turns += 1;
                            });
                          },
                          icon: AnimatedRotation(
                            turns: turns,
                            duration: Duration(milliseconds: 420),
                            curve: Curves.easeInOut,

                            child: SvgPicture.asset(
                              'assets/svg/refresh_icon.svg',
                              width: 20,
                              height: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // absolute center
                  Heading(trainNumber: trainNumber),
                ],
              ),

              //time line
              SizedBox(
                height: 240,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    Center(
                      child: TimeLine(
                        stationObjects: widget.stations,
                        train: widget.train,
                      ),
                    ),
                  ],
                ),
              ),

              //bottom floater
              Ticket(
                departure: widget.stations[0].scheduledDeparture,
                arrival: widget.stations.last.scheduledArrival,
                train: widget.train,
                ticketColor: context.tertiary,
                sourceDestinationColor: context.primary,
                onTicketTapCallback: onTicketTapCallback,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
