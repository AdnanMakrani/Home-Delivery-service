import 'package:flutter/material.dart';
import 'package:untitled/screens/SplashScreen.dart';


void main() {
  runApp(const LuxeLoftApp());
}

class LuxeLoftApp extends StatelessWidget {
  const LuxeLoftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LuxeLoft',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00BFA5)),
        useMaterial3: true,
      ),
      home:  SplashScreen(),
    );
  }
}