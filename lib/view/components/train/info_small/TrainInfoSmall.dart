import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/common/CommonContainer.dart';
import 'package:app/view/components/train/info_large/Ticket.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_corner/smooth_corner.dart';

class TrainInfoSmall extends StatefulWidget {

  final TrainObject trainObject;

  final VoidCallback onTapCallback;
  final VoidCallback onCancelCallback;

  const TrainInfoSmall({
    super.key,
    required this.trainObject,
    required this.onTapCallback,
    required this.onCancelCallback,
  });

  @override
  State<TrainInfoSmall> createState() => _TrainInfoSmallState();
}

class _TrainInfoSmallState extends State<TrainInfoSmall> {
  void onTicketTapCallback() => widget.onTapCallback();

  Widget _progress(
    BuildContext context,
    double distanceTravelled,
    double totalDistance,
  ) {
    double widthPercent = (distanceTravelled / totalDistance);
    return Container(
      height: 48,
      // width: 100,
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: context.secondary,
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          smoothness: 0.6,
        ),
      ),

      child: Stack(
        children: [
          //base
          Container(),
          //top
          FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: widthPercent,
            child: Container(
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                color: context.onSurface,
                shape: SmoothRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  smoothness: 0.6,
                ),
              ),

              child: Text(
                "$distanceTravelled of $totalDistance km",
                style: context.labelMedium?.copyWith(color: context.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: GestureDetector(
        onTap: widget.onTapCallback,
        child: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(16, 0, 16, 0),
          child: CommonContainer(
            color: context.primary,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: 24,
              children: [
                Text(
                  widget.trainObject.trainName,
                  style: context.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                  textAlign: TextAlign.center,
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 32),
                  child: Expanded(child: _progress(context, widget.trainObject.distanceKm / 2, widget.trainObject.distanceKm)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TrainInfoCloseNotifier extends Notification {}
