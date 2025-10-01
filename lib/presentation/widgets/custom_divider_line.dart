import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';

class OrDivider extends StatelessWidget {
  final String text;
  final Color? dividerColor;
  final TextStyle? textStyle;
  final double thickness;
  final double spacing;

  const OrDivider({
    super.key,
    this.text = "or",
    this.dividerColor,
    this.textStyle,
    this.thickness = 1,
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Divider(color: dividerColor, thickness: thickness),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing),
          child: Text(
            text,
            style: textStyle ??
                Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        Expanded(
          child: Divider(color: dividerColor, thickness: thickness),
        ),
      ],
    );
  }
}
