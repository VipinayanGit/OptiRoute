import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:optiroute/Pages/DashBoard/UI/dashboard.dart';
import 'package:optiroute/Pages/MapView/UI/mapview.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Dashboard(), 
      theme: ThemeData.light(),
    );
  }
}

