import 'package:stock_investment_app/features/stockes/domain/entities/stock_response_dto/stock_response_dto.dart';

abstract class IStockRepository {
  Future<StockResponseDto> fetchStockList();
}