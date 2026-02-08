import 'carousel_card_item.dart';
import 'card_animation_model.dart';

class CarouselSection {
  final String title;
  final String billsCount;
  final bool autoScrollEnabled;
  final String orientation;
  final CardsAnimationModel animationConfig;
  final List<CarouselCardItem> items;

  CarouselSection({
    required this.title,
    required this.billsCount,
    required this.autoScrollEnabled,
    required this.orientation,
    required this.animationConfig,
    required this.items,
  });

  factory CarouselSection.fromJson(Map<String, dynamic> json) {
    final body = json['template_properties']['body'];
    final list = json['template_properties']['child_list'] as List;

    return CarouselSection(
      title: body['title'] ?? '',
      billsCount: body['bills_count'] ?? '',
      autoScrollEnabled: body['auto_scroll_enabled'] ?? false,
      orientation: body['orientation'] ?? 'vertical',
      animationConfig:
      CardsAnimationModel.fromJson(body['cards_animation_config'] ?? {}),
      items: list
          .map((e) => CarouselCardItem.fromJson(e))
          .toList(),
    );
  }
}
