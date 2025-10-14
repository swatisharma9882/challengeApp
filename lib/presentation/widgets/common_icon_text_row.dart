import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconTextRow extends StatelessWidget {
  final String iconPath;
  final double spacing;
  final String text;
  final TextStyle? textStyle;
  final double iconSize;
  final Color? iconColor;

  const IconTextRow({
    super.key,
    required this.iconPath,
    required this.text,
    this.textStyle,
    this.spacing = 8.0,
    this.iconSize = 24.0,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final isRasterImage = iconPath.toLowerCase().endsWith('.png') ||
        iconPath.toLowerCase().endsWith('.jpg') ||
        iconPath.toLowerCase().endsWith('.jpeg');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        isRasterImage
            ? Image.asset(
          iconPath,
          height: iconSize,
          width: iconSize,
          color: iconColor,
        )
            : SvgPicture.asset(
          iconPath,
          height: iconSize,
          width: iconSize,
          colorFilter: iconColor != null
              ? ColorFilter.mode(iconColor!, BlendMode.srcIn)
              : null,
        ),
        SizedBox(width: spacing),
        Text(
          text,
          style: textStyle ??
              Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
