import 'package:flutter/material.dart';
import 'Screens/HomeScreen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "AI text detector App",
      home : const HomeScreen(),
    );
  }
}
