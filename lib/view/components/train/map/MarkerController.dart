import 'package:app/data/model/train/PositionModel.dart';
import 'package:app/data/model/train/StationMarkerModel.dart';
import 'package:app/data/respository/StationRepo.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/view/components/train/map/StationMarker.dart';
import 'package:app/view/components/train/map/TrainMarker.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MarkerController {

  int zoomState = 0;

  final TrainRepo _repo = TrainRepo();
  final StationRepo _stationRepo = StationRepo();

  List<PositionModel> allTrainPositionData = [];

  Set<AdvancedMarker> zoom_5 = {};
  Set<AdvancedMarker> zoom_10 = {};
  Set<AdvancedMarker> zoom_15 = {};

  Set<AdvancedMarker> allMarkers = {};

  BitmapDescriptor customIcon = BitmapDescriptor.defaultMarker;

  Future<void> initMarkerIcons() async
  {
    customIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(48, 48)),
      "assets/png/train_marker.png",
    );
  }


  Future<void> initMarkers() async {
    allTrainPositionData = await _repo.getAllTrainPositions();

    for (int i = 0; i < allTrainPositionData.length; i++) {
      var model = allTrainPositionData[i];

      var googleMapMarker = AdvancedMarker(
        markerId: MarkerId(model.trainName),
        position: LatLng(model.currentLat, model.currentLng),
        icon: customIcon
      );

      //100%
      allMarkers.add(googleMapMarker);

      //50%
      if (i % 2 == 0)zoom_15.add(googleMapMarker);

      // 25%
      if (i % 4 == 0)zoom_10.add(googleMapMarker);

      // 10%
      if (i % 10 == 0)zoom_5.add(googleMapMarker);
    }
  }


  Set<AdvancedMarker> getSourceDestinationMarkers(Set<AdvancedMarker> sourceDestinationMarkers, String sourceCode, String destinationCode,)
  {

    StationMarkerModel? sourceMarker = _stationRepo.getStationMarkerFromStationCode(sourceCode);
    StationMarkerModel? destinationMarker = _stationRepo.getStationMarkerFromStationCode(destinationCode);

    if (sourceMarker != null && destinationMarker != null) {
      sourceDestinationMarkers.add(
        AdvancedMarker(
          markerId: MarkerId(sourceMarker.stationCode),
          position: LatLng(sourceMarker.lat, sourceMarker.lng),
        ),
      );

      sourceDestinationMarkers.add(
        AdvancedMarker(
          markerId: MarkerId(destinationMarker.stationCode),
          position: LatLng(destinationMarker.lat, destinationMarker.lng),
        ),
      );

      return sourceDestinationMarkers;
    }

    //nice
    return {};
  }


  //helper functions
  int getZoomState(double zoom) {
    if (zoom <= 7.0) return 0;
    if (zoom <= 8.5) return 1;
    if (zoom <= 10.0) return 2;
    return 3;
  }


  Set<AdvancedMarker> getMarkersForZoom(int zoomState) {
    switch (zoomState) {
      case 0:
        return zoom_5;
      case 1:
        return zoom_10;
      case 2:
        return zoom_15;
      case 3:
        return allMarkers;
      default:
        return {};
    }
  }





}



