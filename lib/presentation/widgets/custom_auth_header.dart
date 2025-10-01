import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomTopHeader extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onBackTap;
  final double iconSize;
  final double circleSize;
  final TextStyle? titleStyle;
  final Color borderColor;

  const CustomTopHeader({
    super.key,
     this.title="",
     required this.iconPath,
     this.onBackTap,
    this.iconSize = 16,
    this.circleSize = 40,
    this.titleStyle,
    this.borderColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (onBackTap != null)
        GestureDetector(
          onTap: onBackTap,
          child: Container(
            height: SizeConfig.getHeight(circleSize),
            width: SizeConfig.getWidth(circleSize),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: borderColor),
            ),
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                height: SizeConfig.getHeight(iconSize),
                width: SizeConfig.getWidth(iconSize),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const Spacer(),
        Text(
          title,
          style:
              titleStyle ??
              Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.blackLight,
                fontWeight: FontWeight.w600,
                fontSize: SizeConfig.getTextSize(18),
              ),
        ),
        const Spacer(),
        SizedBox(width: circleSize),
      ],
    );
  }
}
