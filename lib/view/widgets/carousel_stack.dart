import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';
import 'package:cred_carousel/view/widgets/card_items.dart';

class CarouselStack extends StatelessWidget {
  final List<CarouselCardItem> items;
  final double t;
  final bool isDragging;

  const CarouselStack({
    super.key,
    required this.items,
    required this.t,
    required this.isDragging,
  });

  @override
  Widget build(BuildContext context) {
    const double stackGap = 10.0;
    const double tuckY = 95.0;

    final widgets = items.asMap().entries.where((e) => e.key < 4).map((entry) {
      final index = entry.key;
      final item = entry.value;

      double y = 0, z = 0, rotateX = 0, opacity = 1.0;

      if (index == 0) {
        final moveDown = Curves.easeInOutCubic.transform(t);
        final recedeBack = Curves.easeInQuint.transform(t);

        y = moveDown * (tuckY + (2 * stackGap));
        z = recedeBack * -200;
        rotateX = moveDown * -0.35;

        if (t > 0.8) opacity = 1.0 - ((t - 0.8) * 5);
      } else {
        final easedT = Curves.easeOutCubic.transform(t);

        final startY = tuckY + ((index - 1) * stackGap);
        final endY = index == 1 ? 0 : tuckY + ((index - 2) * stackGap);
        y = startY - (easedT * (startY - endY));

        final startZ = -10.0 * index;
        final endZ = -10.0 * (index - 1);
        z = startZ + (easedT * (endZ - startZ));

        if (index == 1) {
          rotateX = -0.08 * (1 - easedT);
        }
      }

      final scale = (1.0 + (z / 300)).clamp(0.90, 1.0);

      return Positioned(
        key: ValueKey(item.hashCode),
        top: y,
        left: 0,
        right: 0,
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..translate(0.0, 0.0, z)
            ..rotateX(rotateX)
            ..scale(scale, scale * 0.98),
          child: Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: CardItems(item: item),
          ),
        ),
      );
    }).toList();

    final stack = List<Widget>.from(widgets.reversed);
    if (t > 0.10 && stack.length > 1) {
      final flyingCard = stack.removeLast();
      stack.insert(0, flyingCard);
    }

    return Stack(clipBehavior: Clip.none, children: stack);
  }
}
