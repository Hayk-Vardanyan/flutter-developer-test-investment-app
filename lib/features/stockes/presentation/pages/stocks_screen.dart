import 'package:flutter/material.dart';
import 'package:stock_investment_app/features/stockes/presentation/store/stocks_state.dart';
import 'package:stock_investment_app/features/stockes/presentation/wigdets/stock_item.dart';
import 'package:stock_investment_app/injectable.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class StocksScreen extends StatelessWidget {
  const StocksScreen({super.key});

  StocksState get stocksState => getIt<StocksState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Observer(builder: (context) {
        if (stocksState.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (stocksState.error != null) {
          return Center(
            child: Text('Error: ${stocksState.error}'),
          );
        }
        if (stocksState.stocks.isEmpty) {
          return const Center(
            child: Text('No stocks available'),
          );
        }
        return ListView.separated(
          itemBuilder: (_, index) => StockItem(
            stock: stocksState.stocks[index],
          ),
          separatorBuilder: (_, __) => const SizedBox(height: 4),
          itemCount: 2,
        );
      }),
    );
  }
}
