import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum ButtonLeadingType { icon, image, svg }

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final String? leadingImagePath;
  final ButtonLeadingType? leadingType;
  final Gradient? gradient;
  final Color? color;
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
    this.leadingImagePath,
    this.leadingType,
    this.gradient,
    this.color,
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

  Widget? _buildLeading() {
    if (icon != null) return Icon(icon, size: 16, color: foregroundColor);
    if (leadingImagePath != null && leadingType != null) {
      switch (leadingType!) {
        case ButtonLeadingType.image:
          return Image.asset(leadingImagePath!, width: 16, height: 16);
        case ButtonLeadingType.svg:
          return SvgPicture.asset(leadingImagePath!, width: 16, height: 16);
        default:
          return null;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final leading = _buildLeading();

    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leading != null) ...[
          leading,
          const SizedBox(width: 4),
        ],
        Text(
          text,
          style: textStyle ??
              Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: foregroundColor,
              ),
        ),
      ],
    );

    if (isOutlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: borderColor ?? foregroundColor, width: borderWidth),
          padding: EdgeInsets.zero,
          minimumSize: Size(width ?? 0, height ?? 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
        ),
        child: Container(
          width: width,
          height: height,
          padding: padding,
          alignment: Alignment.center,
          child: child,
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient,
            color: gradient == null ? color ?? Colors.orange : null,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Container(
            width: width,
            height: height,
            padding: padding,
            alignment: Alignment.center,
            child: child,
          ),
        ),
      );
    }
  }
}
