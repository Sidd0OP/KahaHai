import 'dart:collection';
import 'dart:convert';

import 'package:app/view/components/train/search/SearchResult.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SearchPageController{

  static const int finalSize = 20;
  static int _currentCacheSize = 0;

  static late SharedPreferences _sharedPreferences;
  static final LinkedHashMap<String, Map<String, dynamic>> _map = LinkedHashMap();

  static Future<void> initCache() async
  {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<void> loadCache() async
  {
    final jsonString = _sharedPreferences.getString("search_cache");

    if (jsonString == null)return;

    try {
      final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
      _map.clear();

      decoded.forEach((key, value) {
        _map[key] = Map<String, dynamic>.from(value);
      });
    } catch (e) {
      _map.clear();
    }

    print("loaded cach");
  }

  static Future<void> saveCache() async
  {
    final jsonString = jsonEncode(_map);

    await _sharedPreferences.setString(
      "search_cache",
      jsonString,
    );
  }


  static void addResultToCache(
      String trainNumber,
      String trainName,
      String sourceStation,
      String destinationStation,
      )
  {

    if (_map.containsKey(trainNumber))
    {
      _map.remove(trainNumber);
      _currentCacheSize--;
    }

    if (_currentCacheSize < finalSize) {
      _currentCacheSize++;
    }else{
      _map.remove(_map.keys.first);
    }

    _map[trainNumber] = {
      'trainNumber': trainNumber,
      'trainName': trainName,
      'sourceStation': sourceStation,
      'destinationStation': destinationStation,
    };

  }

  static List<SearchResult> getRecentSearchResults(Function(String trainNumber) onTap) {

    if(_map.isEmpty)return [];
    List<SearchResult> result = [];
    print("Map Length ${_map.length}");
    print(_map);

    for (String key in _map.keys)
    {
      if(!_map.containsKey(key))continue;

      var map = _map[key]!;
      var trainNumber = map['trainNumber'];
      var trainName = map['trainName'];
      var sourceStation = map['sourceStation'];
      var destinationStation = map['destinationStation'];

      result.add(SearchResult(
        trainNumber: trainNumber,
        trainName: trainName,
        sourceStation: sourceStation,
        destinationStation: destinationStation,
        onTap: onTap,
      ));
    }

    // result.reversed;
    return result;
  }
}