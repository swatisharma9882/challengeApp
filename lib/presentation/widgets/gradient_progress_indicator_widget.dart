import 'package:flutter/material.dart';

class GradientProgressIndicatorWidget extends StatelessWidget {
  final double value;
  final double minHeight;
  final Gradient gradient;
  final Color backgroundColor;
  final BorderRadius borderRadius;

  const GradientProgressIndicatorWidget({
    super.key,
    required this.value,
    this.minHeight = 6,
    this.gradient = const LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        Color(0xFFFC9700),
        Color(0xFFFAB717),
        Color(0xFFF9C924),
      ],
    ),
    this.backgroundColor = const Color(0xffF0F0F0),
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        height: minHeight,
        decoration: BoxDecoration(color: backgroundColor),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: constraints.maxWidth * value,
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: borderRadius,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
