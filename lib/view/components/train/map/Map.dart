import 'dart:ffi';

import 'package:app/data/model/marker/TrainMarker.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/map/MarkerController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:latlong2/latlong.dart';

class Map extends StatefulWidget {
  final TrainObject train;

  const Map({super.key, required this.train});

  @override
  State<Map> createState() => _MapState();
}

class _MapState extends State<Map> {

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
      // sourceDestinationMarkers = markerController.getSourceDestinationMarkers(
      //   sourceDestinationMarkers,
      //   widget.train.sourceStationCode,
      //   widget.train.destinationStationCode,
      // );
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
      // markers: markers,

    );
  }
}
