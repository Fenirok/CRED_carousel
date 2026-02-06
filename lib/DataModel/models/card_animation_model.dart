class CardsAnimationModel {
  final int count;
  final int delay;
  final double duration;

  CardsAnimationModel({
    required this.count,
    required this.delay,
    required this.duration,
  });

  factory CardsAnimationModel.fromJson(Map<String, dynamic> json) {
    return CardsAnimationModel(
      count: json['count'] ?? 0,
      delay: json['delay'] ?? 0,
      duration: double.tryParse(json['duration']?.toString() ?? '') ?? 0.0,
    );
  }
}
