import 'package:app/data/database/DatabaseLoader.dart';
import 'package:app/data/model/object/TrainSearchObject.dart';
import 'package:sqflite/sqflite.dart';

class TrainSearchRepo {
  Future<List<TrainSearchObject>> getTrainSearchResult(String searchString) async {

    List<TrainSearchObject> trainList = [];
    Database db = DatabaseLoader.trainDatabase;
    final List<Map<String, Object?>> result = await db.rawQuery(
        '''
          SELECT *
          FROM train_search
          WHERE train_search MATCH ?
          LIMIT 20
        ''',
        ['$searchString*'],
    );

    for (Map<String, Object?> row in result)
    {
      TrainSearchObject train = TrainSearchObject(
        trainNumber: row['train_no'] as int,
        trainName: row['train_name'] as String,
        source: row['source'] as String,
        destination: row['destination'] as String,
      );
      trainList.add(train);
    }


    return trainList;
  }
}
