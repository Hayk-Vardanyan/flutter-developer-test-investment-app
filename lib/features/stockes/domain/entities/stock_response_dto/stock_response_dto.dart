import 'package:stock_investment_app/features/stockes/domain/entities/meta_dto/meta_dto.dart';
import 'package:stock_investment_app/features/stockes/domain/entities/stock_dto/stock_dto.dart';

class StockResponseDto {
  final List<StockDto> data;
  final MetaDto meta;

  StockResponseDto({
    required this.data,
    required this.meta,
  });

  factory StockResponseDto.fromJson(Map<String, dynamic> json) {
    final dataList =
        (json['data'] as List).map((item) => StockDto.fromJson(item)).toList();

    return StockResponseDto(
      data: dataList,
      meta: MetaDto.fromJson(json['meta']),
    );
  }
}
