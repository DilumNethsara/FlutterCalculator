import 'package:flutter/material.dart';
import 'package:statefull_widg_app/page/calculator.dart';
import 'package:statefull_widg_app/page/calculator_txt_1.dart';
import 'package:statefull_widg_app/page/home_page_no_state.dart';
import 'package:statefull_widg_app/page/home_page_with_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: CalculatorTxt(),
    );
  }
}
