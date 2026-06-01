import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/view/AppTheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../common/CommonContainer.dart';

class Ticket extends StatelessWidget {

  final TrainObject train;
  final String departure;
  final String arrival;
  final Color ticketColor;
  final Color sourceDestinationColor;
  final VoidCallback onTicketTapCallback;

  const Ticket({
    super.key,
    required this.train,
    required this.ticketColor,
    required this.sourceDestinationColor,
    required this.onTicketTapCallback,
    required this.departure,
    required this.arrival,
  });


  Widget _sourceDestinationTime(
    BuildContext context,
    Color color,
    String location,
    String time,
  ) {
    return Container(
      // height: 48,
      constraints: const BoxConstraints(minWidth: 140, maxWidth: 140),
      padding: EdgeInsets.fromLTRB(20, 4, 20, 4),
      decoration: ShapeDecoration(
        color: color,
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          smoothness: 0.6,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            location,
            style: context.titleMedium?.copyWith(fontWeight: FontWeight.w900),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            time,
            style: context.labelMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String trainName = train.trainName;
    String sourceStationCode = train.sourceStationCode;
    String destinationStationCode = train.destinationStationCode;

    return GestureDetector(
      onTap: onTicketTapCallback,
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(16, 0, 16, 0),
        child: CommonContainer(
          color: ticketColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 14,
            children: [
              Text(
                trainName,
                style: context.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),

              Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //source
                  _sourceDestinationTime(
                    context,
                    sourceDestinationColor,
                    sourceStationCode,
                    departure,
                  ),

                  //arrow container
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: context.onSurface,
                      shape: SmoothRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        smoothness: 0.6,
                      ),
                    ),
                    child: SvgPicture.asset(
                      "assets/svg/arrow.svg",
                      width: 16,
                      height: 16,
                    ),
                  ),

                  //destination
                  _sourceDestinationTime(
                    context,
                    sourceDestinationColor,
                    destinationStationCode,
                    arrival,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
