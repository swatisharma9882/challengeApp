import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class LeaderboardItemWidget extends StatelessWidget {
  final int rank;
  final String name;
  final String image;
  final int streakDays;
  final int points;

  const LeaderboardItemWidget({
    super.key,
    required this.rank,
    required this.name,
    required this.image,
    required this.streakDays,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('#$rank', style: Theme.of(context).textTheme.bodySmall),
            SizedBox(width: SizeConfig.getWidth(10)),
            Container(
              width: SizeConfig.getWidth(55),
              height: SizeConfig.getHeight(55),
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: Image.asset(image, fit: BoxFit.contain),
            ),
            SizedBox(width: SizeConfig.getWidth(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.bodySmall),
                SizedBox(height: SizeConfig.getHeight(8)),
                Row(
                  children: [
                    SvgPicture.asset(AppImages.streakIcon),
                    SizedBox(width: SizeConfig.getWidth(3)),
                    Text(
                      '$streakDays days',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textLightGrey),
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            RichText(
              textAlign: TextAlign.right,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$points\n',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(
                    text: 'points',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
