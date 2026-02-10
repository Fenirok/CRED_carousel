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
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: w * 0.014,
        vertical: h * 0.0125,),
      child: Container(
        height: h * 0.1125,
        padding: EdgeInsets.symmetric(horizontal:  w * 0.028),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(w * 0.028),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(90),
              blurRadius: w * 0.014,
            ),
          ],
        ),
        child: Row(
          children: [
            CardLogo(url: item.logoUrl),
            SizedBox(width:  w * 0.028),
            CardTitleSection(item: item),
            CardButtonSection(item: item),
          ],
        ),
      ),
    );
  }
}
