class TrainSearchObject {

  final int trainNumber;
  final String trainName;
  final String source;
  final String destination;

  TrainSearchObject({
    required this.trainNumber,
    required this.trainName,
    required this.source,
    required this.destination,
  });

  factory TrainSearchObject.fromJson(
      Map<String, dynamic> json,
      ) {

    return TrainSearchObject(
      trainNumber: json["train_no"] ?? 0,
      trainName: json["train_name"] ?? "",
      source: json["source"] ?? "",
      destination: json["destination"] ?? "",
    );
  }

}