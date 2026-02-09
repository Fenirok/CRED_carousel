import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';

class AnimatedFooterText extends StatelessWidget {
  final CarouselCardItem item;

  const AnimatedFooterText({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    if (item.hasFlipper && item.flipperConfig != null) {
      final ValueNotifier<bool> finished = ValueNotifier(false);

      return ValueListenableBuilder<bool>(
        valueListenable: finished,
        builder: (_, done, __) {
          if (done) {
            return _footerText(item.flipperConfig!.finalText);
          }

          return AnimatedTextKit(
            animatedTexts: item.flipperConfig!.items.map(
                  (text) => FadeAnimatedText(
                text,
                duration: Duration(
                  milliseconds: item.flipperConfig!.flipDelay,
                ),
                textStyle: const TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                  color: Colors.redAccent,
                ),
              ),
            ).toList(),
            totalRepeatCount: item.flipperConfig!.flipCount,
            isRepeatingAnimation: false,
            onFinished: () => finished.value = true,
          );
        },
      );
    }

    if (item.footerText == null || item.footerText!.isEmpty) {
      return const SizedBox.shrink();
    }

    return _footerText(item.footerText!);
  }

  Widget _footerText(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: Colors.redAccent,
      ),
    );
  }
}
