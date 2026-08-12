import 'package:flutter/material.dart';
import 'buttonsearch.dart';
import 'home.dart';
import 'login.dart';
import 'details.dart';
import 'navbar.dart';
import 'search.dart';
import 'signin.dart';
import 'splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:    Splash (),
    );
  }
}