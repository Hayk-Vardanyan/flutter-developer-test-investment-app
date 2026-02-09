import 'package:flutter/material.dart';
import 'package:stock_investment_app/core/services/get_it.dart';
import 'package:stock_investment_app/features/stockes/presentation/pages/stocks_screen.dart';

void main() {
  registerGetIt();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stock Investment',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: StocksScreen(),
    );
  }
}
