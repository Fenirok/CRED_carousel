import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import '../../DataModel/models/flipper_config_model.dart';

class FlippingFooter extends StatelessWidget {
  final FlipperConfigModel config;
  final TextStyle? textStyle;

  const FlippingFooter({
    super.key,
    required this.config,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedTextKit(
      animatedTexts: config.items
          .map(
            (text) => FadeAnimatedText(
          text,
          duration: Duration(milliseconds: config.flipDelay),
          textStyle: textStyle ??
              const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
        ),
      )
          .toList(),


      totalRepeatCount: config.flipCount, // usually 1
      isRepeatingAnimation: false,
      pause: Duration(milliseconds: config.flipDelay ~/ 2),

      // After animation ends → final state remains
      onFinished: () {},
    );
  }
}
