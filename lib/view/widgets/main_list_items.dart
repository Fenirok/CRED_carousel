import 'package:cred_carousel/view/widgets/card_items.dart';
import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';



class MainListItems extends StatelessWidget {
  final List<CarouselCardItem> items;

  const MainListItems({super.key, required this.items});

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
