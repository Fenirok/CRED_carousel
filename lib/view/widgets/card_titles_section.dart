import 'package:flutter/material.dart';
import '../../DataModel/models/carousel_card_item.dart';

class CardTitleSection extends StatelessWidget {
  final CarouselCardItem item;

  const CardTitleSection({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            item.subTitle,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
