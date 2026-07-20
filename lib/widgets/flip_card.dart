import 'dart:math';
import 'package:flutter/material.dart';

class FlipCard extends StatelessWidget {
  final bool flipped;
  final Widget front;
  final Widget back;

  const FlipCard({
    super.key,
    required this.flipped,
    required this.front,
    required this.back,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: flipped ? 1.0 : 0.0),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        final angle = value * pi;
        final showBack = value >= 0.5;
        final content = showBack ? back : front;

        final tilt = Matrix4.identity()
          ..setEntry(3, 2, 0.0012)
          ..rotateY(angle);

        if (showBack) {
          return Transform(
            alignment: Alignment.center,
            transform: tilt,
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateY(pi),
              child: content,
            ),
          );
        }

        return Transform(
          alignment: Alignment.center,
          transform: tilt,
          child: content,
        );
      },
    );
  }
}
