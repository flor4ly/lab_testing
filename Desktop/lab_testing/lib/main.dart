import 'package:flutter/material.dart';
import 'package:lab_testing/counter_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab Testing',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterApp(),
    );
  }
}