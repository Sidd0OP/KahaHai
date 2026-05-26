import 'package:app/data/model/object/StationObject.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/info_large/TrainInfoLarge.dart';
import 'package:app/view/components/train/info_small/TrainInfoSmall.dart';
import 'package:app/view/components/train/map/Map.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  bool expandedState = false;

  late TrainObject train;
  late List<StationObject> stations;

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


  //used to load data which has been passed from the previous screen
  //here the train object and list of station objects are passed
  @override
  void didChangeDependencies()
  {
    super.didChangeDependencies();

    List<dynamic> trainStationData =
    (ModalRoute.of(context)?.settings.arguments as List<dynamic>);

    train = trainStationData[0] as TrainObject;
    stations = trainStationData[1] as List<StationObject>;

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.primary,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Map(train: train),

          AnimatedSlide(
            curve: Curves.easeInOutCubic,
            offset: expandedState ? Offset(0, 1) : Offset.zero,
            duration: Duration(milliseconds: 880),

            child: TrainInfoSmall(
              trainObject: train,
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
                  onCancelCallback: onCancelCallback,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
