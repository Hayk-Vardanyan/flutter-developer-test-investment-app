import 'package:stock_investment_app/core/dio_client/dio_client.dart';
import 'package:stock_investment_app/features/stockes/domain/entities/stock_response_dto/stock_response_dto.dart';

class StockApiService {
  StockApiService(DioClient dioClient) : _dioClient = dioClient;

  final DioClient _dioClient;

  Future<StockResponseDto> fetchStocks() async {
    final response = await _dioClient.dio.get('/stocks/list');
    final data = ( response).data;
    return StockResponseDto.fromJson(data);
  }
}
