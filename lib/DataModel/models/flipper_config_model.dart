class FlipperConfigModel {
  final int flipCount;
  final int flipDelay;
  final List<String> items;
  final String finalText;

  FlipperConfigModel({
    required this.flipCount,
    required this.flipDelay,
    required this.items,
    required this.finalText,
  });

  factory FlipperConfigModel.fromJson(Map<String, dynamic> json) {
    return FlipperConfigModel(
      flipCount: json['flip_count'] ?? 0,
      flipDelay: json['flip_delay'] ?? 0,
      items: (json['items'] as List)
          .map((e) => e['text'].toString())
          .toList(),
      finalText: json['final_stage']?['text'] ?? '',
    );
  }
}
