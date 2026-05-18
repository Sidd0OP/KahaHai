import 'package:app/data/model/train/StationModel.dart';
import 'package:app/data/model/train/TrainModel.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/container/TrainInfoLarge.dart';
import 'package:app/view/components/train/cards/Ticket.dart';
import 'package:app/view/components/train/container/TrainInfoSmall.dart';
import 'package:app/view/components/train/map/MapDisplay.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../data/model/train/JourneyModel.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  bool expandedState = false;

  late TrainModel train;
  late List<StationModel> stations;

  //cool
  void onTapCallback() {
    expandedState = !expandedState;
    setState(() {});
  }

  void onCancelCallback() => Navigator.pushNamed(context, "/SearchPage");

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies()
  {
    super.didChangeDependencies();

    List<dynamic> trainStationData =
    (ModalRoute.of(context)?.settings.arguments as List<dynamic>);

    train = trainStationData[0] as TrainModel;
    stations = trainStationData[1] as List<StationModel>;

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.primary,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          MapDisplay(train: train),

          AnimatedSlide(
            curve: Curves.easeInOutCubic,
            offset: expandedState ? Offset(0, 1) : Offset.zero,
            duration: Duration(milliseconds: 880),

            child: TrainInfoSmall(
              train: train,
              onTapCallback: onTapCallback,
              onCancelCallback: onCancelCallback,
            ),
          ),

          AnimatedSlide(
            curve: Curves.easeInOutCubic,
            offset: expandedState ? Offset.zero : Offset(0, 1),
            duration: Duration(milliseconds: 640),

            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(height: 100, color: context.primary),
                TrainInfoLarge(
                  train: train,
                  stations: stations,
                  onTapCallback: onTapCallback,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
