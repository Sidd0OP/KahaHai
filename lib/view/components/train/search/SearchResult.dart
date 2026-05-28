import 'package:app/view/AppTheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_corner/smooth_corner.dart';

class SearchResult extends StatelessWidget {
  final String trainName;
  final String trainNumber;
  final String sourceStation;
  final String destinationStation;
  final void Function(String trainNumber) onTap;

  const SearchResult({
    super.key,
    required this.trainName,
    required this.trainNumber,
    required this.sourceStation,
    required this.destinationStation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(trainNumber);
      },
      child: Container(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
        // height: 92,
        decoration: ShapeDecoration(
          color: context.primary,
          shape: SmoothRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            smoothness: 0.8,
            side: BorderSide(width: 1, color: context.onSurface.withAlpha(25)),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 16,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 32,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  decoration: ShapeDecoration(
                    color: context.tertiary,
                    shape: SmoothRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      smoothness: 0.8,
                    ),
                  ),
                  child: Text(trainNumber, style: context.titleMedium),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),

                    child: Text(
                      trainName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: context.titleMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  height: 28,
                  alignment: Alignment.center,
                  padding: EdgeInsets.fromLTRB(16, 2, 0, 2),
                  decoration: ShapeDecoration(
                    color: context.secondary,
                    shape: SmoothRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(14),
                        bottomLeft: Radius.circular(14),
                      ),
                      smoothness: 0.8,
                    ),
                  ),
                  child: Text("$sourceStation  ->", style: context.labelMedium),
                ),

                // SvgPicture.asset(
                //   "assets/svg/arrow.svg",
                //   height: 16,
                //   colorFilter: ColorFilter.mode(
                //     context.onSurface,
                //     BlendMode.srcIn,
                //   ),
                // ),
                Container(
                  height: 28,
                  alignment: Alignment.center,
                  padding: EdgeInsets.fromLTRB(0, 2, 16, 2),
                  decoration: ShapeDecoration(
                    color: context.secondary,
                    shape: SmoothRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(14),
                        bottomRight: Radius.circular(14),
                      ),
                      smoothness: 0.8,
                    ),
                  ),
                  child: Text(
                    "  $destinationStation",
                    style: context.labelMedium,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
