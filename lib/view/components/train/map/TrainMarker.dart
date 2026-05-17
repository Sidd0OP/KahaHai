import 'dart:math' as Math;

import 'package:flutter/cupertino.dart';

class TrainMarker extends StatelessWidget {

  final double angle;
  final String imageUrl;

  const TrainMarker({super.key, required this.angle , required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      child: Transform.rotate(
        angle:  angle * Math.pi / 180,
        child: Image.asset(imageUrl),
      ),
    );
  }
}
