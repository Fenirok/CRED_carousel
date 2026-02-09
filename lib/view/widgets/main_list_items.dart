import 'package:cred_carousel/view/widgets/card_items.dart';
import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';

class MainListItems extends StatefulWidget {
  final List<CarouselCardItem> items;


  const MainListItems({super.key, required this.items});

  @override
  State<MainListItems> createState() => _MainListItemsState();
}

class _MainListItemsState extends State<MainListItems> {


  @override
  Widget build(BuildContext context) {
    final firstCard = CardItems(item: widget.items[0]);
    final stackedItems = widget.items.sublist(1);
    final int visibleCount = widget.items.length > 2 ? 3 : widget.items.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        firstCard,

        if (stackedItems.isNotEmpty)
          Transform.translate(
            offset: const Offset(0, -18),
            child: Stack(
              alignment: Alignment.topCenter,
              children: List.generate(visibleCount, (index) {
                final reverseIndex = visibleCount - index - 1;
                final offsetY = reverseIndex * 18.0;
                final sizeScale = 1 - (reverseIndex * 0.085);


                return Align(
                  alignment: Alignment.topCenter,
                  child: Transform.translate(
                    offset: Offset(0, offsetY),
                    child: Transform.scale(
                      scale: sizeScale,
                      alignment: Alignment.topCenter,
                      child: CardItems(item: stackedItems[reverseIndex]),
                    ),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }
}


