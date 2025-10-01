import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomRichText extends StatelessWidget {
  final String normalText;
  final String actionText;
  final VoidCallback onTap;
  final TextStyle? normalStyle;
  final TextStyle? actionStyle;
  final TextAlign textAlign;

  const CustomRichText({
    super.key,
    required this.normalText,
    required this.actionText,
    required this.onTap,
    this.normalStyle,
    this.actionStyle,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: RichText(
        textAlign: textAlign,
        text: TextSpan(
          text: normalText,
          style: normalStyle ??
              Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: SizeConfig.getTextSize(12),
                fontWeight: FontWeight.w400,
                color: AppColors.white, // default normal text color
              ),
          children: [
            TextSpan(
              text: actionText,
              style: actionStyle ??
                  Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize:  SizeConfig.getTextSize(12),
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryMid,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
