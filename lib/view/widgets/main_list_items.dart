import 'package:flutter/material.dart';
import '../../DataModel/models/carousel_card_item.dart';
import 'carousel_card.dart';

class MainListItem extends StatelessWidget {
  final List<CarouselCardItem> items;

  const MainListItem({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Align(
          heightFactor: 0.3,
          alignment: Alignment.topCenter,
          child: CarouselCard(item: items[index]),
        );
      },
    );
  }
}
