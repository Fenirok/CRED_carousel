import 'package:flutter/material.dart';
import '../../DataModel/models/carousel_card_item.dart';

class CardTitleSection extends StatelessWidget {
  final CarouselCardItem item;

  const CardTitleSection({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: TextStyle(
              fontSize: w * 0.035,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            item.subTitle,
            style: TextStyle(
              fontSize: w * 0.033,
              fontWeight: FontWeight.w700,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
