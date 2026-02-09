class MetaDto {
  final double count;

  MetaDto({
    required this.count,
  });

  factory MetaDto.fromJson(Map<String, dynamic> json) {
    return MetaDto(
      count: (json['count'] as num).toDouble(),
    );
  }
}
