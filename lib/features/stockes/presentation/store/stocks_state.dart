import 'package:dio/dio.dart';
import 'package:mobx/mobx.dart';
import 'package:stock_investment_app/features/stockes/domain/entities/stock_dto/stock_dto.dart';
import 'package:stock_investment_app/features/stockes/domain/repositories/stock_repository.dart';

part 'stocks_state.g.dart';

class StocksState = StocksStateBase with _$StocksState;

abstract class StocksStateBase with Store {
  StocksStateBase(this._stockRepository) {
    fetchStocks();
  }

  final IStockRepository _stockRepository;

  @observable
  ObservableList<StockDto> stocks = ObservableList<StockDto>();

  @observable
  bool isLoading = false;

  @observable
  String? error;

  Future<void> fetchStocks() async {
    isLoading = true;
    try {
      final response = await _stockRepository.fetchStockList();
      stocks = response.data.asObservable();
    } on DioException catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
    }
  }
}
