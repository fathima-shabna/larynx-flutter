import 'package:flutter/material.dart';
import 'package:larynxapp/complaint.dart';
import 'package:larynxapp/feedback.dart';
import 'package:larynxapp/history.dart';
import 'package:larynxapp/home.dart';
import 'package:larynxapp/larynxdetection.dart';
import 'package:larynxapp/login.dart';
import 'package:larynxapp/profile.dart';
import 'package:larynxapp/register.dart';
import 'package:larynxapp/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}
