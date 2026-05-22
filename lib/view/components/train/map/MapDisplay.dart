import 'dart:ffi';

import 'package:app/data/model/train/PositionModel.dart';
import 'package:app/data/model/train/TrainModel.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/map/logic/MarkerController.dart';
import 'package:app/view/components/train/map/TrainMarker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:latlong2/latlong.dart';

class MapDisplay extends StatefulWidget {
  final TrainModel train;

  const MapDisplay({super.key, required this.train});

  @override
  State<MapDisplay> createState() => _MapDisplayState();
}

class _MapDisplayState extends State<MapDisplay> {

  Set<AdvancedMarker> markers = {};
  Set<AdvancedMarker> sourceDestinationMarkers = {};

  late GoogleMapController mapController;
  late MarkerController markerController;

  final LatLng _center = const LatLng(28.7041, 77.1025);

  double cameraZoom = 5.0;
  int zoomState = 0;

  void _onMapCreated(GoogleMapController controller) => mapController = controller;

  void updateMarkersFromZoom( double cameraZoom)
  {

    final newZoomState = markerController.getZoomState(cameraZoom);
    if (newZoomState == zoomState) return;

    setState(() {
      zoomState = newZoomState;
      markers = markerController.getMarkersForZoom(newZoomState);
    });
  }

  void displayMarkers() async {
    await markerController.initMarkerIcons();
    await markerController.initMarkers();

    setState(() {
      //all train markers
      markers = markerController.zoom_5;
      //source destination markers
      sourceDestinationMarkers = markerController.getSourceDestinationMarkers(
        sourceDestinationMarkers,
        widget.train.sourceStationCode,
        widget.train.destinationStationCode,
      );
    });
  }



  @override
  void initState()
  {
    super.initState();
    markerController = MarkerController();
    displayMarkers();
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      mapType: MapType.normal,
      onMapCreated: _onMapCreated,
      buildingsEnabled: false,
      minMaxZoomPreference: MinMaxZoomPreference(5, 14),
      initialCameraPosition: CameraPosition(target: _center, zoom: 6.0),

      onCameraIdle: () async
      {
        final zoom = await mapController.getZoomLevel();
        updateMarkersFromZoom(zoom);
        // print(zoom);
      },
      markers: markers,

    );
  }
}
