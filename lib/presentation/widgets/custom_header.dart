import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomHeader extends StatelessWidget {
  final String title;
  final List<String>? boldWords;
  final VoidCallback? onBack;
  final String? rightButtonText;
  final VoidCallback? onRightButtonTap;
  final String? rightIconPath;
  final bool showBackButton;

  const CustomHeader({
    super.key,
    required this.title,
    this.boldWords,
    this.onBack,
    this.rightButtonText,
    this.onRightButtonTap,
    this.rightIconPath,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final words = title.split(' ');

    return Container(
      padding: EdgeInsets.only(
        top: SizeConfig.getHeight(20),
        left: SizeConfig.getWidth(16),
        right: SizeConfig.getWidth(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (showBackButton)
            GestureDetector(
              onTap: onBack ?? () => Navigator.pop(context),
              child: SvgPicture.asset(
                AppImages.backIcon,
                width: SizeConfig.getWidth(32),
                height: SizeConfig.getHeight(32),
              ),
            ),
          SizedBox(width: SizeConfig.getWidth(8)),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: words.map((word) {
                  final isBold = boldWords?.contains(word) ?? false;
                  return TextSpan(
                    text: '$word ',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.white,
                      fontWeight: isBold ? FontWeight.w600 : FontWeight.w300,
                    ),
                  );
                }).toList(),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          if (rightButtonText != null || rightIconPath != null) ...[
            CustomElevatedButton(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              height: SizeConfig.getHeight(35),
              text: rightButtonText ?? '',
              icon: Icons.add,
              onPressed: () {
                onRightButtonTap?.call();
              },
              gradient: AppColors.textGradient,
              textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600, fontSize: 10),
              borderRadius: 22,
            ),
          ],
        ],
      ),
    );
  }
}
