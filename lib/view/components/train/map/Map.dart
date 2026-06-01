import 'dart:ffi';

import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/view/AppTheme.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'MarkerController.dart';



class Map extends StatefulWidget {

  final TrainObject train;
  const Map({super.key, required this.train});

  @override
  State<Map> createState() => _MapState();
}

class _MapState extends State<Map> {

  Set<Marker> markers = {};
  Set<Marker> sourceDestinationMarkers = {};
  Set<Polyline> sourceDestinationPolylines = {};

  late Marker liveTrainMarker;

  late GoogleMapController mapController;
  late MarkerController markerController;

  final LatLng _center = const LatLng(28.7041, 77.1025);

  double cameraZoom = 5.0;
  int zoomState = 0;

  void _onMapCreated(GoogleMapController controller)
  {
    mapController = controller;



    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(
            widget.train.currentLat!,
            widget.train.currentLng!,
          ),
          zoom: 14,
        ),
      ),
      duration: Duration(seconds: 4),
    );
  }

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

    await markerController.initMarkers();

    sourceDestinationMarkers = await markerController.getSourceDestinationMarkers(
      widget.train.sourceStationCode,
      widget.train.destinationStationCode,
    );

    sourceDestinationPolylines = await markerController.getSourceDestinationPolyLine(
      widget.train.sourceStationCode,
      widget.train.destinationStationCode,
    );

    markers = markerController.zoom_5;

    setState((){});
  }



  @override
  void initState()
  {
    super.initState();

    liveTrainMarker = Marker(
      markerId: MarkerId(widget.train.trainName),
      position: LatLng(widget.train.currentLat!, widget.train.currentLng!),
      icon: MarkerController.liveTrainIcon,
      infoWindow: InfoWindow(
        title: widget.train.trainName,
        snippet: widget.train.trainNumber.toString(),
      ),
    );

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

        //later even more optimisation idea
        // final bounds = await mapController.getVisibleRegion();
        // print("SW: ${bounds.southwest.latitude}, ${bounds.southwest.longitude}");
        // print("NE: ${bounds.northeast.latitude}, ${bounds.northeast.longitude}");
      },
      markers: {...markers, liveTrainMarker},
      polylines: sourceDestinationPolylines,

    );
  }
}
