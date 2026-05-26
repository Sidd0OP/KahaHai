class TrainObject {

  //static details
  String trainNumber;
  String trainName;
  String sourceStationCode;
  String sourceStationName;
  String destinationStationCode;
  String destinationStationName;
  String returnTrainNumber;
  int travelTimeMinutes;
  int totalHalts;
  double distanceKm;

  //live details
  String? journeyDate;
  double? currentDistanceKm = 0;
  String stationCode;
  double? currentLat = 0;
  double? currentLng = 0;
  double? distanceFromLastStationKm = 0;


  TrainObject({
    required this.trainNumber,
    required this.trainName,
    required this.sourceStationCode,
    required this.sourceStationName,
    required this.destinationStationCode,
    required this.destinationStationName,
    required this.returnTrainNumber,
    required this.travelTimeMinutes,
    required this.totalHalts,
    required this.distanceKm,
  }): stationCode = sourceStationCode;

  factory TrainObject.fromJson(Map<String, dynamic> json) {

    return TrainObject(

      trainNumber: json["trainNumber"] ?? "",
      trainName: json["trainName"] ?? "",
      sourceStationCode: json["sourceStationCode"] ?? "",
      sourceStationName: json["sourceStationName"] ?? "",
      destinationStationCode: json["destinationStationCode"] ?? "",
      destinationStationName: json["destinationStationName"] ?? "",
      returnTrainNumber: json["returnTrainNumber"] ?? "",
      travelTimeMinutes: json["travelTimeMinutes"] ?? 0,
      totalHalts: json["totalHalts"] ?? 0,
      distanceKm: (json["distanceKm"] ?? 0).toDouble(),
    );
  }


  void updateLiveDetails(Map<String , dynamic> liveData)
  {
    journeyDate = liveData["journeyDate"];

    if(liveData["currentLocation"] == null)return;
    Map<String , dynamic> liveLocation = liveData["currentLocation"];

    stationCode = liveLocation["stationCode"] ?? stationCode;
    currentLat = liveLocation["latitude"]?.toDouble();
    currentLng = liveLocation["longitude"]?.toDouble();
    currentDistanceKm = liveLocation["distanceFromOriginKm"]?.toDouble();
    distanceFromLastStationKm = liveLocation["distanceFromLastStationKm"]?.toDouble();

    print("new data Station Code: ${stationCode} Lat: ${currentLat} Lng: ${currentLng} Distance: ${currentDistanceKm}");
  }
}
