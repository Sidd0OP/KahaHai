import 'package:app/data/database/DatabaseLoader.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/map/MarkerController.dart';
import 'package:app/view/screens/SearchPage.dart';
import 'package:app/view/screens/TrackingPage.dart';
import 'package:app/view/screens/controller/SearchPageController.dart';
import 'package:flutter/material.dart';

void main() async{

  //required idk why
  WidgetsFlutterBinding.ensureInitialized();

  //load search data and image assets
  await SearchPageController.initCache();
  await SearchPageController.loadCache();
  await DatabaseLoader.loadDatabase();
  await MarkerController.initMarkerIcons();

  runApp(const App());
}

class App extends StatelessWidget {

  //constructor
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    //root of ui
    return MaterialApp(
      title: 'Kaha Hai',
      theme: AppTheme.appTheme,
      home: const SearchPage(),
      routes: {
        "/SearchPage": (context) => SearchPage(),
        "/TrackingPage": (context) => TrackingPage(),
      },
    );
  }
}

