import 'package:stock_investment_app/features/stockes/domain/entities/price_dto/price_dto.dart';

class StockDto {
  final String id;
  final String companyName;
  final String tradingSymbol;
  final String logo;
  final String currency;
  final bool shariahCheck;
  final String analysisDate;
  final bool isCompliant;
  final PriceDto price;

  StockDto({
    required this.id,
    required this.companyName,
    required this.tradingSymbol,
    required this.logo,
    required this.currency,
    required this.shariahCheck,
    required this.analysisDate,
    required this.isCompliant,
    required this.price,
  });

  factory StockDto.fromJson(Map<String, dynamic> json) {
    return StockDto(
      id: json['id'],
      companyName: json['companyName'],
      tradingSymbol: json['tradingSymbol'],
      logo: json['logo'],
      currency: json['currency'],
      shariahCheck: json['shariahCheck'],
      analysisDate: json['analysisDate'],
      isCompliant: json['isCompliant'],
      price: PriceDto.fromJson(json['price']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'tradingSymbol': tradingSymbol,
      'logo': logo,
      'currency': currency,
      'shariahCheck': shariahCheck,
      'analysisDate': analysisDate,
      'isCompliant': isCompliant,
      'price': price.toJson(),
    };
  }
}
