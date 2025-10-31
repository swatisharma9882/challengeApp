import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0F0F0F);
  static const Color cardBackground = Color(0xFF1A1A1A);
  static const Color surface = Color(0xFF121212);

  static const Color primary = Color(0xFFFC9700);
  static const Color primaryMid = Color(0xFFFAB717);
  static const Color primaryLight = Color(0xFFF9C924);
  static const Color primaryExtraLight = Color(0xFFF0D468);
  static const Color yellowLight = Color(0xFFFFCF18);
  static const Color yellowLightest = Color(0xFFFFD843);
  static const Color darkOrange = Color(0xFFF9672B);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color textBlack = Color(0xFF1E1E1E);
  static const Color blackLight = Color(0xff1B1B1D);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFBDBDBD);
  static const Color lightestGrey = Color(0xFFBBBBBB);
  static const Color darkGrey = Color(0xFF2C2C2C);
  static const Color blackGrey = Color.fromRGBO(255, 255, 255, 0.15);
  static const Color textGrey = Color(0xff535353);
  static const Color textLightGrey = Color(0xFF858585);
  static const Color dividerColor = Color(0xffECEDF2);
  static const Color otpBorderColor = Color(0xff343434);
  static const Color otpFilledColor = Color(0xff131314);
  static const Color greyBoarder=Color(0xff707070);
  static const Color termsColor=Color(0xffF1F1F1);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB3B3B3);
  static const Color textHint = Color(0xFF757575);
  static const Color textPointer = Color(0xFFAEAEAE);
  static const Color priceColor = Color(0xFFB5FF7D);


  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color completed = Color(0xFF00EB4E);
  static const Color transparent = Colors.transparent;

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primary,
      primaryMid,
      primaryLight,
      primaryExtraLight,
    ],
    stops: [0.15, 0.9,1.0,0.0],
  );

  static const LinearGradient textGradient =  LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      primary,
      primaryMid,
      primaryLight,
    ],
  );
  static const LinearGradient onBoardingBlackGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.black38, Colors.black87, Colors.black],
    stops: [0.0, 0.7, 0.9],
  );


  static List<Map<String, dynamic>> gradientConfigs = [
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xff76FF68).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFCDFFC8),
      'categoryText': Color(0xFF00B834),
    },
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xFF3F00ED).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFC7DCFF),
      'categoryText': Color(0xFF004DFF),
    },
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xFFFF1F87).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFFFD9EA),
      'categoryText': Color(0xFFFF0479),
    },
    {
      'gradient': [
        Color(0xFFFFFFFF).withValues(alpha: 0.15),
        Color(0xFFBF00FF).withValues(alpha: 0.15)
      ],
      'categoryBg': Color(0xFFE9D7FF),
      'categoryText': Color(0xFF8A38F5),
    },
  ];
}


