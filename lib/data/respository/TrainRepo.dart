import 'package:app/data/model/marker/TrainMarker.dart';
import 'package:app/data/model/object/StationObject.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/data/model/transport/Railway.dart';
import 'package:app/data/services/TrainService.dart';


class TrainRepo {

  /*

  - Get Json From API

  - Convert Json to Objects, catch or throw exceptions if faults found

  - Return the objects

  */


  Future<List<TrainMarker>> getAllTrainPositions() async
  {
    Map<String, dynamic> jsonObject= {};

    try{
      jsonObject = await TrainService().getAllTrainMapData();
    }catch(e){
      throw Exception("Api call failed to get all train position in Service");
    }

    if (jsonObject["success"] != null && jsonObject["success"] != true)
    {
      throw Exception("Failed to parse json of Get All train Positions in Repo");
    }

    if(jsonObject["data"] == null)
    {
      throw Exception("Data element is null in json of Get All train Positions in Repo");
    }

    List<dynamic> trainData = jsonObject["data"];

    return trainData.where((trainJson) {
      return trainJson["current_lat"] != null && trainJson["current_lng"] != null &&
          trainJson["next_lat"] != null && trainJson["next_lng"] != null;
      }
    ).map((trainJson) => TrainMarker.fromJson(trainJson)).toList();
  }



  /*


    ----------------------------------------------------------------
      Working Method

      1. Get Full train data
      2. Create the Train object and Station objects from static data
      3. Update the objects with live data
      4. Return the JourneyData object
     ---------------------------------------------------------------


     */

  Future<Railway> getJourneyData(String trainNumber, String date) async {

    Map<String, dynamic> jsonObject= {};

    try{
      jsonObject = await TrainService().getTrainData("full",trainNumber,date);
    }catch(e){
      throw Exception("Api call failed to get journey data in train Service");
    }

    if (jsonObject["success"] != null && jsonObject["success"] != true)
    {
      throw Exception("Failed to parse json of journey data in Repo");
    }

    if (jsonObject["data"] == null)
    {
      throw Exception("Data element is null in json of get journey data in Repo");
    }

    Map<String, dynamic> trainData = jsonObject["data"];

    //Train from train
    TrainObject train = TrainObject.fromJson(trainData["train"]);

    //Stations from route
    List<StationObject> stations = (trainData["route"] as List<dynamic>)
        .map((stationObject) => StationObject.fromJson(stationObject))
        .toList();

    Map<String, StationObject> stationCodeMap = {};
    for (StationObject model in stations) {
      stationCodeMap[model.stationCode] = model;
    }


    if ((trainData["metadata"] as Map<String, dynamic>)["hasLiveData"]) {
      Map<String, dynamic> liveData = trainData["liveData"];
      Map<String, dynamic> liveLocation = liveData["currentLocation"];

      //Update Train Details with live details
      train.updateLiveDetails(liveData, liveLocation);

      List<dynamic> liveStations = liveData["route"];

      //Update Station Details with live details
      _updateStationLiveDetails(liveStations, stationCodeMap);
    }

    return Railway(train: train, station: stations);
  }

  //------------------------------------------------------------------------

  Future<void> getOnlyLiveJourneyData(TrainObject train,
      List<StationObject> stations,) async {}


//|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||


  void _updateStationLiveDetails(
      List<dynamic> liveStations,
      Map<String, StationObject> stationCodeMap
      )
  {
    for (int i = 0; i < liveStations.length; i++) {
      Map<String, dynamic> liveStation = liveStations[i];

      stationCodeMap[liveStation["stationCode"]]?.updateLiveStationInfo(liveStation);

    }
  }
}




