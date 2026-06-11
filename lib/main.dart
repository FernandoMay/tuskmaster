import 'package:flutter/material.dart';
import 'package:tuskmaster/constants.dart';
import 'package:tuskmaster/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TuskMaster',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.cyan,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      ),
      home: const Home(),
    );
  }
}
