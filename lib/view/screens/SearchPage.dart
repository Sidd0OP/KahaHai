import 'package:app/data/model/train/JourneyModel.dart';
import 'package:app/data/model/train/StationModel.dart';
import 'package:app/data/model/train/TrainModel.dart';
import 'package:app/data/respository/TrainRepo.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/cards/Floater.dart';
import 'package:app/view/components/train/container/SearchResult.dart';
import 'package:app/view/components/train/container/TransportOption.dart';
import 'package:app/view/components/train/pill/Pill.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../components/train/cards/Search.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TrainRepo _repo = TrainRepo();
  bool loading = false;

  void onSearchSubmit(String trainData, DateTime selectedDate) {
    loading = true;
    String trainNumber = trainData;

    String day = selectedDate.day.toString().padLeft(2, '0');
    String month = selectedDate.month.toString().padLeft(2, '0');

    String dateString = "${selectedDate.year}-$month-$day";
    loadJourneyInfo(trainNumber, dateString);
  }

  void loadJourneyInfo(String trainData, String date) async {
    loading = true;
    print("Loading finished");
    JourneyDataModel journey = await _repo.getJourneyData(trainData, date);

    TrainModel train = journey.train;
    List<StationModel> stations = journey.station;

    goToTrackingPage(train, stations);
  }

  void goToTrackingPage(TrainModel train, List<StationModel> stations) {
    loading = false;
    Navigator.pushNamed(context, "/TrackingPage", arguments: [train, stations]);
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
            Floater(
              color: context.primary,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                spacing: 16,
                children: [
                  //buttons
                  TransportOption(),
                  Search(onSearchSubmit: onSearchSubmit),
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
                      children: [
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                        SearchResult(),
                      ],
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

//SearchResult(), SearchResult(), SearchResult()
