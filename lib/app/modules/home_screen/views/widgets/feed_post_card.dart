import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/helpers.dart';
import 'package:sworn_app/data/model/response_model/community_post_response.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';


class FeedPostCard extends StatelessWidget {
  const FeedPostCard({super.key, required this.communityPost});
  final CommunityItem communityPost;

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
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: NetworkImage(communityPost.userId?.profilePhoto ?? ''),
                  fit: BoxFit.cover,
                ),
              ),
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
                          text: communityPost.userId?.name,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        const TextSpan(text: ' completed '),
                        TextSpan(
                          text: communityPost.potId?.title,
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
                  Helpers.timeAgo(
                  DateTime.parse(communityPost.createdAt ?? DateTime.now().toIso8601String()),
    ),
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
              Helpers.streakDays(communityPost.createdAt ?? DateTime.now().toIso8601String(), communityPost.potId?.startDate),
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
            child:CachedNetworkImage(
              imageUrl: communityPost.post??'',
              height: SizeConfig.getHeight(210),
              width: double.infinity,
              fit: BoxFit.cover,

              placeholder: (context, url) => Shimmer(
                duration: const Duration(seconds: 3),
                interval: const Duration(seconds: 5),
                color: AppColors.white,
                colorOpacity: 0.2,
                enabled: true,
                direction: const ShimmerDirection.fromLTRB(),
                child: Container(height: SizeConfig.getHeight(210), width: double.infinity, color: AppColors.grey),
              ),

              errorWidget: (context, url, error) => Container(
                height: SizeConfig.getHeight(210),
                width: double.infinity,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),       color: AppColors.grey,),


                alignment: Alignment.center,
                child: const Icon(Icons.error, color: Colors.white, size: 40),
              ),

              imageBuilder: (context, imageProvider) => Container(
                height: SizeConfig.getHeight(210),
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                ),
              ),
            ),
          ),
        ),



        SizedBox(height: SizeConfig.getHeight(12)),

        // Padding(
        //   padding: EdgeInsets.only(left: SizeConfig.getWidth(70)),
        //   child: Row(
        //     children: [
        //       Row(
        //         children: [
        //           SvgPicture.asset(AppImages.heartIcon),
        //           SizedBox(width: SizeConfig.getWidth(5)),
        //           Text(
        //             communityPost['likes'].toString(),
        //             style: Theme.of(context)
        //                 .textTheme
        //                 .labelSmall
        //                 ?.copyWith(color: AppColors.lightestGrey),
        //           ),
        //         ],
        //       ),
        //       SizedBox(width: SizeConfig.getWidth(25)),
        //       Row(
        //         children: [
        //           SvgPicture.asset(AppImages.commentIcon),
        //           SizedBox(width: SizeConfig.getWidth(5)),
        //           Text(
        //             communityPost['comments'].toString(),
        //             style: Theme.of(context)
        //                 .textTheme
        //                 .labelSmall
        //                 ?.copyWith(color: AppColors.lightestGrey),
        //           ),
        //         ],
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}
