import 'package:flutter/material.dart';
import 'package:tugas3_bmi/kalkulator_bmi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF236B67)),
        useMaterial3: true,
      ),
      home: const KalkulatorBmi(),
      debugShowCheckedModeBanner: false,
    );
  }
}
