class PriceDto {
  final double amount;
  final double changePercent;

  PriceDto({
    required this.amount,
    required this.changePercent,
  });

  factory PriceDto.fromJson(Map<String, dynamic> json) {
    return PriceDto(
      amount: (json['amount'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'changePercent': changePercent,
    };
  }
}