import 'package:flutter/material.dart';
import 'package:stock_investment_app/features/stockes/domain/entities/stock_dto/stock_dto.dart';

class StockItem extends StatelessWidget {
  const StockItem({
    super.key,
    required this.stock,
  });

  final StockDto stock;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.network(stock.logo),
        const SizedBox(width: 6),
        Column(
          children: [
            Text(stock.companyName),
            const SizedBox(height: 4),
            Text(stock.tradingSymbol),
          ],
        ),
        const Spacer(),
        Column(
          children: [
            Text(stock.price.toString()),
            const SizedBox(height: 4),
            Text(stock.price.changePercent.toString()),
          ],
        ),
      ],
    );
  }
}
