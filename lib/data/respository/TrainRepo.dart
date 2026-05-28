import 'package:app/data/model/marker/TrainMarker.dart';
import 'package:app/data/model/object/StationObject.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/data/model/transport/Railway.dart';
import 'package:app/data/services/TrainService.dart';


class TrainRepo {

  //to update live station details
  static Map<String, StationObject> stationCodeMap = {};


  /*

  - Get Json From API

  - Convert Json to Objects, catch or throw exceptions if faults found
  - Return the objects

  */


  static Future<List<TrainMarker>> getAllTrainPositions() async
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

  static Future<Railway> getJourneyData(String trainNumber, String date) async {

    Map<String, dynamic> jsonObject = {};
    Map<String, dynamic> trainStaticLiveData = {};

    TrainObject train;
    List<StationObject> stations;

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

    trainStaticLiveData = jsonObject["data"];

    if (trainStaticLiveData["train"] == null || trainStaticLiveData["route"] == null)
    {
      throw Exception("Train or route element is null in json of get journey data in Repo");
    }


    //Train object from train
    train = TrainObject.fromJson(trainStaticLiveData["train"]);

    //Station object list from route
    stations = (trainStaticLiveData["route"] as List<dynamic>)
        .map((stationObject) => StationObject.fromJson(stationObject))
        .toList();

    //hash map to update station with live details
    for (StationObject stationObject in stations)
    {
      stationCodeMap[stationObject.stationCode] = stationObject;
    }


    if ((trainStaticLiveData["metadata"] as Map<String, dynamic>)["hasLiveData"])
    {
      Map<String, dynamic> liveData = trainStaticLiveData["liveData"];

      _updateTrainLiveDetails(liveData, train);
      _updateStationLiveDetails(liveData, stationCodeMap);
    }

    return Railway(train: train, station: stations);
  }

  //------------------------------------------------------------------------

  static Future<void> updateLiveJourneyData(TrainObject train, List<StationObject> stations,) async
  {
    Map<String, dynamic> jsonObject= {};

    try{
      jsonObject = await TrainService().getTrainData("live",train.trainNumber,train.journeyDate!);
    }catch(e){
      throw Exception("Api call failed to get journey data in train Service");
    }

    if (jsonObject["success"] != null && jsonObject["success"] != true)
    {
      throw Exception("Failed to parse json of Get All train Positions in Repo");
    }

    if(jsonObject["data"] == null)
    {
      throw Exception("Data element is null in json of Get All train Positions in Repo");
    }

    Map<String , dynamic> trainStationLiveData = {};
    trainStationLiveData = jsonObject["data"];

    _updateTrainLiveDetails(trainStationLiveData, train);
    _updateStationLiveDetails(trainStationLiveData, stationCodeMap);


  }
















//|||||||||||||||||||||||||||||||||||||||||||||||||||||       Private Methods       ||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||

  static void _updateTrainLiveDetails(Map<String, dynamic> liveData, TrainObject train)
  {                         //wtf
    train.updateLiveDetails(liveData);
  }

  static void _updateStationLiveDetails(Map<String, dynamic> liveData, Map<String, StationObject> stationCodeMap)
  {
    if(liveData["route"] == null)return;
    List<dynamic> liveStations = liveData["route"];

    for (int i = 0; i < liveStations.length; i++)
    {
      Map<String, dynamic> liveStation = liveStations[i];
      stationCodeMap[liveStation["stationCode"]]?.updateLiveStationInfo(liveStation);
    }
  }
}




