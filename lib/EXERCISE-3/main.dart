import 'package:flutter/material.dart';
import 'package:flutter_application_1/weatherApp/ui/temperatureScreen.dart';
import 'package:flutter_application_1/weatherApp/ui/welcomeScreen.dart';
import 'package:w6_practice/EXERCISE-3/ui/screens/temperature_screen.dart';
import 'package:w6_practice/EXERCISE-3/ui/screens/welcome_screen.dart';

class TemperatureApp extends StatefulWidget {
  const TemperatureApp({super.key});

  @override
  State<TemperatureApp> createState() {
    return _TemperatureAppState();
  }
}

class _TemperatureAppState extends State<TemperatureApp> {
  bool isWelcome = true;

  void welcomeState() {
    setState(() {
      isWelcome = !isWelcome;
    });
  }

  @override
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff16C062), Color(0xff00BCDC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: isWelcome
              ? WelcomeScreen(isWelcome: welcomeState)
              : TemperatureScreen(),
        ),
      ),
    );
  }
}

void main() {
  runApp(const TemperatureApp());
}
