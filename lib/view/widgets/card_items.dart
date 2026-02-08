import 'package:cred_carousel/view/widgets/card_button_section.dart';
import 'package:cred_carousel/view/widgets/card_titles_section.dart';
import 'package:flutter/material.dart';
import 'card_logo.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';

class CardItems extends StatelessWidget {
  final CarouselCardItem item;

  const CardItems({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      child: Container(
        height: 90,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(90),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            CardLogo(url: item.logoUrl),
            const SizedBox(width: 10),
            CardTitleSection(item: item),
            CardButtonSection(item: item),
          ],
        ),
      ),
    );
  }
}
