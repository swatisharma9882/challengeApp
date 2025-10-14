import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/custom_header.dart';

class CommonLayout extends StatelessWidget {
  final Widget child;
  final String headerTitle;
  final List<String>? boldWords;
  final String? rightButtonText;
  final VoidCallback? onRightButtonTap;
  final double? padding;

  const CommonLayout({
    super.key,
    required this.child,
    required this.headerTitle,
    this.boldWords,
    this.rightButtonText,
    this.onRightButtonTap,
    this.padding= 20,

  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(padding??20)),
              child: CustomHeader(
                title: headerTitle,
                boldWords: boldWords ?? [],
                rightButtonText: rightButtonText,
                onRightButtonTap: onRightButtonTap,
              ),
            ),

            child,
            SizedBox(height: SizeConfig.getHeight(25)),
            Image.asset(AppImages.bottomImage),
            SizedBox(height: SizeConfig.getHeight(25)),
          ],
        ),
      ),
    );
  }
}
