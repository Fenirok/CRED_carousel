import 'package:cred_carousel/view/widgets/animated_footer_text.dart';
import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';


class CardButtonSection extends StatelessWidget {
  final CarouselCardItem item;

  const CardButtonSection({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 50,
            width: 115,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Colors.black,
            ),
            child: Center(
              child: Text(
                item.primaryCtaTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 20,
            child: AnimatedFooterText(item: item),
          ),
        ],
      ),
    );
  }
}
