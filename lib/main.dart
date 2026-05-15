import 'package:flutter/material.dart';
import 'package:project/homepages/aicompanion.dart';
import 'package:project/homepages/homepage.dart';
import 'package:project/homepages/navagationmode.dart';
import 'package:project/homepages/objectdetection.dart';
import 'package:project/homepages/signlanguagetranslator.dart';
import 'package:project/homepages/textreader.dart';
import 'splash screen/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Splashscreen());
  }
}
