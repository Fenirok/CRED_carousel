import 'package:flutter/material.dart';

class CardLogo extends StatelessWidget {
  final String url;

  const CardLogo({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      height:  w * 0.125,
      width:  w * 0.125,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade300, width:  w * 0.0042),
      ),
      child: Center(
        child: Image.network(url, height: w * 0.072, width: w * 0.072),
      ),
    );
  }
}
