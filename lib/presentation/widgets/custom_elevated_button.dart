import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final Gradient? gradient;
  final Color foregroundColor;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double? width;
  final double? height;
  final TextStyle? textStyle;
  final bool isOutlined;
  final Color? borderColor;
  final double borderWidth;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.gradient,
    this.foregroundColor = Colors.white,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    this.borderRadius = 20,
    this.width,
    this.height,
    this.textStyle,
    this.isOutlined = false,
    this.borderColor,
    this.borderWidth = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: borderColor ?? foregroundColor, width: borderWidth),
          padding: EdgeInsets.zero,
          minimumSize: Size(width ?? 0, height ?? 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Container(
          width: width,
          height: height,
          padding: padding,
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: foregroundColor),
                const SizedBox(width: 4),
              ],
              Text(
                text,
                style: textStyle ??
                    Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontSize: SizeConfig.getTextSize(10),
                      fontWeight: FontWeight.w400,
                      color: foregroundColor,
                    ),
              ),
            ],
          ),
        ),
      );
    } else {
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size(width ?? 0, height ?? 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient ?? AppColors.textGradient,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Container(
            width: width,
            height: height,
            padding: padding,
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 16, color: foregroundColor),
                  const SizedBox(width: 4),
                ],
                Text(
                  text,
                  style: textStyle ??
                      Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: SizeConfig.getTextSize(10),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}

