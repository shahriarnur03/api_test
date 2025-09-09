import 'package:api_test/view/screen1.dart';
import 'package:api_test/view/screen2.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Screeen2(),
      debugShowCheckedModeBanner: false,
    );
  }
}