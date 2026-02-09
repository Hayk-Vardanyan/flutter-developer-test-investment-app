import 'package:stock_investment_app/features/stockes/data/api_services/remote/stock_api_service.dart';
import 'package:stock_investment_app/features/stockes/domain/entities/stock_response_dto/stock_response_dto.dart';

import 'package:stock_investment_app/features/stockes/domain/repositories/stock_repository.dart';

class StockRepositoryImpl implements IStockRepository {
  final StockApiService stockApiService;

  StockRepositoryImpl(this.stockApiService);

  @override
  Future<StockResponseDto> fetchStockList() {
    return stockApiService.fetchStocks();
  }
}
