// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'core/dio_client/dio_client.dart' as _i17;
import 'features/stockes/data/api_services/remote/stock_api_service.dart'
    as _i528;
import 'features/stockes/domain/repositories/stock_repository.dart' as _i1017;
import 'features/stockes/presentation/store/stocks_state.dart' as _i738;
import 'features/stockes/stock_module.dart' as _i260;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final stockModule = _$StockModule();
    gh.lazySingleton<_i17.DioClient>(() => _i17.DioClient());
    gh.lazySingleton<_i528.StockApiService>(
        () => stockModule.stockApiService(gh<_i17.DioClient>()));
    gh.lazySingleton<_i1017.IStockRepository>(
        () => stockModule.provideStockRepository(gh<_i528.StockApiService>()));
    gh.lazySingleton<_i738.StocksState>(
        () => stockModule.provideStocksState(gh<_i1017.IStockRepository>()));
    return this;
  }
}

class _$StockModule extends _i260.StockModule {}
