import 'package:flutter/material.dart';

class CardLogo extends StatelessWidget {
  final String url;

  const CardLogo({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
      ),
      child: Center(
        child: Image.network(url, height: 26, width: 26),
      ),
    );
  }
}
