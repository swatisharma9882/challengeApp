import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final double borderRadius;
  final TextStyle? textStyle;
  final double? height;
  final double? width;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.borderRadius = 5.0,
    this.textStyle,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width ?? SizeConfig.getWidth(75),
        height: height ?? SizeConfig.getWidth(41),
        decoration: BoxDecoration(
          color: AppColors.blackGrey,
          borderRadius: BorderRadius.circular(borderRadius),

        ),
        alignment: Alignment.center,
        child: Text(
            text,
            style: textStyle ??
                Theme.of(context).textTheme.bodySmall,
        ),

      ),
    );
  }
}

