import 'package:film/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movieflix',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F6F6),
        primaryColor: Colors.black,
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color(0xFF232B42)),
        ),
        cardColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}
