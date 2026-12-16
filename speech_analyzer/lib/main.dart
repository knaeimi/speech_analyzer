/// This file holds MyApp which sets up the application and theme and the main function which runs the app

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:speech_analyzer/pages/home_page.dart';
import 'controllers/analysis_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AnalysisController(),
      child: MaterialApp(
        title: 'Speech Analyzer',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(0, 195, 157, 246)
          , surface: Color.fromARGB(230, 0, 11, 69)),
        ),
        home: HomePage(),
      ),
    );
  }
}
