//import 'package:cred_carousel/DataModel/models/flipper_config_model.dart';
import 'flipper_config_model.dart';

class CarouselCardItem {
  final String title;

  final String subTitle;
  final String paymentAmount;
  final String? paymentTag;
  final String logoUrl;
  final String? backgroundImageUrl;
  final String? footerText;
  final FlipperConfigModel? flipperConfig;
  final String primaryCtaTitle;

  CarouselCardItem({
    required this.title,

    required this.subTitle,
    required this.paymentAmount,
    required this.logoUrl,
    required this.primaryCtaTitle,
    this.paymentTag,
    this.backgroundImageUrl,
    this.footerText,
    this.flipperConfig,
  });

  bool get hasFlipper => flipperConfig != null;

  factory CarouselCardItem.fromJson(Map<String, dynamic> json) {
    final props = json['template_properties'];
    final body = props['body'];
    final background = props['background'];

    return CarouselCardItem(
      title: body['title'] ?? '',
      subTitle: body['sub_title'] ?? '',
      paymentAmount: body['payment_amount'] ?? '',
      paymentTag: body['payment_tag'],
      logoUrl: body['logo']?['url'] ?? '',
      backgroundImageUrl: background?['asset']?['url'],
      footerText: body['footer_text'],
      flipperConfig: body['flipper_config'] != null
          ? FlipperConfigModel.fromJson(body['flipper_config'])
          : null,
      primaryCtaTitle:
      props['ctas']?['primary']?['title'] ?? '',
    );
  }
}
