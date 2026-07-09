import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const SmartVillageApp());
}

class SmartVillageApp extends StatelessWidget {
  const SmartVillageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Smart Village",

      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),

      home: const HomeScreen(),
    );
  }
}
