import 'package:app/data/model/object/StationObject.dart';

import '../object/TrainObject.dart';

class Railway {

  final TrainObject train;
  final List<StationObject> station;

  Railway({required this.train, required this.station});
}
