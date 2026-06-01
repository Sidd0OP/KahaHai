import 'package:app/data/model/marker/TrainMarker.dart';
import 'package:app/data/model/marker/StationMarker.dart';
import 'package:app/data/respository/StationRepo.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MarkerController {

  int zoomState = 0;

  // final TrainRepo _repo = TrainRepo();
  late StationRepo stationRepo = StationRepo();

  List<TrainMarker> allTrainPositionData = [];

  Set<Marker> zoom_5 = {};
  Set<Marker> zoom_10 = {};
  Set<Marker> zoom_15 = {};

  Set<Marker> allMarkers = {};

  static BitmapDescriptor trainIcon = BitmapDescriptor.defaultMarker;
  static BitmapDescriptor liveTrainIcon = BitmapDescriptor.defaultMarker;
  static BitmapDescriptor stationIcon = BitmapDescriptor.defaultMarker;

  static Future<void> initMarkerIcons() async
  {
    trainIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(
          size: Size(10, 23)),
      "assets/png/live_train_marker_icon.png",
    );

    liveTrainIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(
          size: Size(32, 32)),
      "assets/png/tracking_marker_icon.png",
    );
  }


  Future<void> initMarkers() async {
    allTrainPositionData = await TrainRepo.getAllTrainPositions();

    for (int i = 0; i < allTrainPositionData.length; i++) {
      var model = allTrainPositionData[i];

      var googleMapMarker = Marker(
          markerId: MarkerId(model.trainName),
          position: LatLng(model.currentLat, model.currentLng),
          icon: trainIcon,
          infoWindow: InfoWindow(
            title: model.trainName,
            snippet: model.trainNumber.toString(),
          ),
          rotation: model.angle
      );

      //100%
      allMarkers.add(googleMapMarker);

      //50%
      if (i % 2 == 0) zoom_15.add(googleMapMarker);

      // 25%
      if (i % 4 == 0) zoom_10.add(googleMapMarker);

      // 10%
      if (i % 20 == 0) zoom_5.add(googleMapMarker);
    }
  }


  Future<Set<Marker>> getSourceDestinationMarkers(String sourceCode,String destinationCode,) async
  {
    StationMarker? sourceMarker = await stationRepo.getStationMarker(sourceCode);
    StationMarker? destinationMarker = await stationRepo.getStationMarker(destinationCode);

    if (sourceMarker != null && destinationMarker != null) {
      var source = Marker(
        markerId: MarkerId("Source"),
        position: LatLng(sourceMarker.lat, sourceMarker.lng),
        icon: stationIcon,
      );
      var destination = Marker(
        markerId: MarkerId("Destination"),
        position: LatLng(destinationMarker.lat, destinationMarker.lng),
        icon: stationIcon,
      );

      return {source, destination};
    }
    return {};
  }

  //you are so bad at this
  Future<Set<Polyline>> getSourceDestinationPolyLine(String sourceCode,String destinationCode,) async
  {
    StationMarker? sourceMarker = await stationRepo.getStationMarker(sourceCode);
    StationMarker? destinationMarker = await stationRepo.getStationMarker(destinationCode);

    if (sourceMarker != null && destinationMarker != null) {
      return {
        Polyline(
          polylineId: const PolylineId('train_route'),
          color: Colors.black,
          points: [
            LatLng(sourceMarker.lat, sourceMarker.lng),
            LatLng(destinationMarker.lat, destinationMarker.lng),
          ],
          width: 4,
          geodesic: false,
          endCap: Cap.roundCap
        )
      };
    }
    return {};
  }




//helper functions
int getZoomState(double zoom) {
  if (zoom <= 7.0) return 0;
  if (zoom <= 8.5) return 1;
  if (zoom <= 10.0) return 2;
  return 3;
}


Set<Marker> getMarkersForZoom(int zoomState) {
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



