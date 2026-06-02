import 'package:app/data/model/object/StationObject.dart';
import 'package:app/data/model/object/TrainObject.dart';
import 'package:app/data/model/object/TrainSearchObject.dart';
import 'package:app/data/model/transport/Railway.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/data/respository/TrainSearchRepo.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/common/CommonContainer.dart';
import 'package:app/view/components/train/search/SearchResult.dart';
import 'package:app/view/components/train/search/OptionContainer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../components/train/search/SearchInput.dart';
import 'controller/SearchPageController.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  late TrainSearchRepo searchRepo = TrainSearchRepo();

  String finalDate = "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}";
  bool loading = false;


  List<SearchResult> searchWidgets = [];
  List<SearchResult> recentWidgets = [];

  Future<void> onSearchSubmit(String searchQuery, DateTime selectedDate) async
  {


    String day = selectedDate.day.toString().padLeft(2, '0');
    String month = selectedDate.month.toString().padLeft(2, '0');

    finalDate = "${selectedDate.year}-$month-$day";
    List<TrainSearchObject> searchObjects = await searchRepo.getTrainSearchResult(searchQuery);

    List<SearchResult> tempSearchWidgets = searchObjects.map(
                                                          (t) => SearchResult(
                                                              trainNumber: t.trainNumber.toString(),
                                                              trainName: t.trainName,
                                                              sourceStation: t.source,
                                                              destinationStation: t.destination,
                                                              onTap: onSearchResultTap,
                                                            ),
                                                          )
                                                          .toList();

    setState(() {
      searchWidgets = tempSearchWidgets;
    });
  }

  void onSearchResultTap(String trainNumber) async
  {

    print(trainNumber);
    print(finalDate);

    loading = true;
    Railway journey = await TrainRepo.getJourneyData(trainNumber, finalDate);
    loading = false;

    TrainObject train = journey.train;
    List<StationObject> stations = journey.station;

    goToTrackingPage(train, stations);
  }

  void goToTrackingPage(TrainObject train, List<StationObject> stations)
  {
    Navigator.pushNamed(context, "/TrackingPage", arguments: [train, stations]);
  }

  @override
  void initState() {
    super.initState();
    recentWidgets = SearchPageController.getRecentSearchResults(onSearchResultTap);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.primary,
      appBar: AppBar(
        backgroundColor: context.primary,
        elevation: 0,
        title: Text("KahaHai", style: context.titleLarge),
        centerTitle: true,
        automaticallyImplyLeading: false,

        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(radius: 18, backgroundColor: context.onSurface),
          ),
        ],
      ),
      body: SafeArea(
        top: true,
        left: false,
        right: false,
        bottom: false,
        minimum: EdgeInsets.fromLTRB(0, 10, 0, 0),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            //Search Area
            CommonContainer(
              color: context.primary,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                spacing: 16,
                children: [
                  //buttons
                  OptionContainer(),
                  SearchInput(onSearchSubmit: onSearchSubmit),
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: EdgeInsetsGeometry.only(left: 24),
              child: Text(
                "Recent",
                style: context.headlineLarge?.copyWith(
                  fontSize: 40,
                  fontWeight: FontWeight(1000),
                ),
              ),
            ),
            SizedBox(height: 16),

            //Recommendations
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 16, right: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 16,
                      children: searchWidgets.isEmpty ? recentWidgets : searchWidgets,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}