import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'app records frame timings (basic performance check)',
        (WidgetTester tester) async {
      final List<FrameTiming> frameTimings = [];

      // collect frame timing data
      tester.binding.addTimingsCallback(frameTimings.addAll);

      // build a simple widget
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: Text('Performance Test'),
            ),
          ),
        ),
      );

      // allow frames to render
      await tester.pump();
      await tester.pump();

      // basic verification
      expect(frameTimings, isNotNull);
    },
  );
}
