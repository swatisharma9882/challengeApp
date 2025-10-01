import 'package:flutter/material.dart';

class SizeConfig {
  static late double screenWidth;
  static late double screenHeight;
  static late TextScaler _textScaler;

  static const double designWidth = 440;
  static const double designHeight = 956;

  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    screenWidth = mediaQuery.size.width;
    screenHeight = mediaQuery.size.height;
    _textScaler = mediaQuery.textScaler;
  }

  static double getWidth(double inputWidth) {
    return (inputWidth / designWidth) * screenWidth;
  }

  static double getHeight(double inputHeight) {
    return (inputHeight / designHeight) * screenHeight;
  }

  static double getTextSize(double baseSize) {
    double scaledSize = _textScaler.scale(baseSize);

    double maxScale = 1.2;
    double minScale = 1.0;

    double clampedSize = baseSize * (scaledSize / baseSize).clamp(minScale, maxScale);
    return clampedSize;
  }
}
 