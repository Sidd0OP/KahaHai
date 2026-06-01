import 'package:app/data/database/DatabaseLoader.dart';
import 'package:app/view/AppTheme.dart';
import 'package:app/view/components/train/map/MarkerController.dart';
import 'package:app/view/screens/SearchPage.dart';
import 'package:app/view/screens/TrackingPage.dart';
import 'package:flutter/material.dart';

void main() async{

  //load database before app starts
  WidgetsFlutterBinding.ensureInitialized();

  //load search data and image assets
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

