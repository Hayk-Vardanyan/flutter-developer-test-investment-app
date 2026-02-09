import 'package:injectable/injectable.dart';
import 'package:stock_investment_app/core/dio_client/dio_client.dart';
import 'package:stock_investment_app/features/stockes/data/api_services/remote/stock_api_service.dart';
import 'package:stock_investment_app/features/stockes/data/repositories/stock_repository_impl.dart';
import 'package:stock_investment_app/features/stockes/domain/repositories/stock_repository.dart';
import 'package:stock_investment_app/features/stockes/presentation/store/stocks_state.dart';

@module
abstract class StockModule {
  @lazySingleton
  IStockRepository provideStockRepository(StockApiService stockApiService) {
    return StockRepositoryImpl(stockApiService);
  }

  @lazySingleton
  StockApiService stockApiService(DioClient dioClient) {
    return StockApiService(dioClient);
  }

  @lazySingleton
  StocksState provideStocksState(IStockRepository stockRepository) {
    return StocksState(stockRepository);
  }
}
