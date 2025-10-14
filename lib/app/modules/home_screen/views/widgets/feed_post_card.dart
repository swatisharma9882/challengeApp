import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';


class FeedPostCard extends StatelessWidget {
  const FeedPostCard({super.key, required this.communityPost});
  final Map<String,dynamic> communityPost;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: SizeConfig.getWidth(50),
              height: SizeConfig.getHeight(50),
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: Image.asset(communityPost['profileImage'], fit: BoxFit.contain),
            ),
            SizedBox(width: SizeConfig.getWidth(12)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: communityPost['userName'],
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        const TextSpan(text: ' completed '),
                        TextSpan(
                          text: communityPost['challengeTitle'],
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ],
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontWeight: FontWeight.w300),
                    ),
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                  Text(
                    communityPost['timeAgo'],
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppColors.lightestGrey),
                  ),
                ],
              ),
            ),

            SizedBox(width: SizeConfig.getWidth(5)),
            SvgPicture.asset(AppImages.streakIcon),
            SizedBox(width: 6),
            Text(
              communityPost['streakDays'],
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.lightestGrey),
            ),
          ],
        ),

        SizedBox(height: SizeConfig.getHeight(12)),

        Padding(
          padding: EdgeInsets.only(left: SizeConfig.getWidth(50)),
          child: Container(
            height: SizeConfig.getHeight(220),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
            child: Image.asset(communityPost['postImage'], fit: BoxFit.contain),
          ),
        ),

        SizedBox(height: SizeConfig.getHeight(12)),

        Padding(
          padding: EdgeInsets.only(left: SizeConfig.getWidth(70)),
          child: Row(
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppImages.heartIcon),
                  SizedBox(width: SizeConfig.getWidth(5)),
                  Text(
                    communityPost['likes'].toString(),
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppColors.lightestGrey),
                  ),
                ],
              ),
              SizedBox(width: SizeConfig.getWidth(25)),
              Row(
                children: [
                  SvgPicture.asset(AppImages.commentIcon),
                  SizedBox(width: SizeConfig.getWidth(5)),
                  Text(
                    communityPost['comments'].toString(),
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppColors.lightestGrey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
