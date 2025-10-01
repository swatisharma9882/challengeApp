import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/text_styles.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class GradientButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Gradient gradient;
  final double borderRadius;
  final TextStyle? textStyle;
  final double? height;
  final double? width;

  const GradientButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.gradient = AppColors.buttonGradient,
    this.borderRadius = 10.0,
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
        width: width ?? SizeConfig.getWidth(400),
        height: height ?? SizeConfig.getWidth(65),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.15),
              offset: Offset(0, 4),
              blurRadius: 4,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style:
              textStyle ??
              AppTextStyles.bodySmallBold.copyWith(
                fontSize: SizeConfig.getTextSize(12),
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
