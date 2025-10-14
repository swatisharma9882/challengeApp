import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class PodiumTopUserWidget extends StatelessWidget {
  final String name;
  final String image;
  final int points;
  final String podiumImage;
  final double? left;
  final double? right;
  final double bottom;

  const PodiumTopUserWidget({
    super.key,
    required this.name,
    required this.image,
    required this.points,
    required this.podiumImage,
    this.left,
    this.right,
    required this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    Widget column = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 25, backgroundImage: AssetImage(image)),
        SizedBox(height: SizeConfig.getHeight(6)),
        Text(
          name,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.primaryLight,
            fontSize: SizeConfig.getTextSize(8),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: SizeConfig.getHeight(6)),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.getWidth(15),
            vertical: SizeConfig.getWidth(4),
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors.darkOrange,
          ),
          child: Text(
            '$points',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: SizeConfig.getTextSize(8),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: SizeConfig.getHeight(10)),
        SvgPicture.asset(podiumImage, width: SizeConfig.getWidth(90)),
      ],
    );

    if (left != null || right != null) {
      return Positioned(
        left: left,
        right: right,
        bottom: bottom,
        child: column,
      );
    }

    return Align(
      alignment: Alignment.bottomCenter,
      child: column,
    );
  }
}
