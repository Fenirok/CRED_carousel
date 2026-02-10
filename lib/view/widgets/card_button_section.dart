import 'package:cred_carousel/view/widgets/animated_footer_text.dart';
import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';


class CardButtonSection extends StatelessWidget {
  final CarouselCardItem item;

  const CardButtonSection({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: h * 0.0625,
            width: w * 0.32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(w * 0.016),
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
          SizedBox(height: h * 0.005),
          SizedBox(
            height:  h * 0.025,
            child: AnimatedFooterText(item: item),
          ),
        ],
      ),
    );
  }
}
