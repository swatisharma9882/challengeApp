import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/data/model/response_model/pod_detail_response.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class PotDetailScreen extends StatelessWidget {
  final PotData potData;
  final Color categoryBg;
  final Color categoryText;
  final List<Color> gradient;

  const PotDetailScreen({super.key, required this.potData,required this.categoryText,required this.categoryBg,required this.gradient});

  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      headerTitle: S.of(context).challengeDetails,
      boldWords: [S.of(context).details],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(16)),
              child: CachedNetworkImage(
                imageUrl: potData.image??'',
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
                  child: Container(
                    height: SizeConfig.getHeight(210),
                    width: double.infinity,
                    color: AppColors.grey,
                  ),
                ),

                errorWidget: (context, url, error) => Container(
                  height: SizeConfig.getHeight(210),
                  width: double.infinity,
                  color: AppColors.grey,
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
            SizedBox(height: SizeConfig.getHeight(15)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  potData.title ?? '',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
                ),
                SvgPicture.asset(AppImages.shareIcon),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(10)),
            Text(
              potData.description ?? '',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: Color(0xffBEBEBE), fontWeight: FontWeight.w400),
            ),

            SizedBox(height: SizeConfig.getHeight(20)),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(AppImages.calenderIcon),
                SizedBox(width: SizeConfig.getWidth(5)),
                Text('${potData.duration.toString()} days', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppColors.white)),

                SizedBox(width: SizeConfig.getWidth(25)),

                SvgPicture.asset(AppImages.communityIcon),
                SizedBox(width: SizeConfig.getWidth(5)),
                Text(potData.totalParticipants.toString(), style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppColors.white)),

           Spacer(),

                Container(
                  alignment: Alignment.center,
                  height: SizeConfig.getHeight(25),
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                  decoration: BoxDecoration(color:potData.paidChallenge=='paid'?AppColors.priceColor: AppColors.white, borderRadius: BorderRadius.circular(20)),
                  child: Text(potData.paidChallenge=='paid'?'\$${potData.amount.toString()}':'Free', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.black)),
                ),

                SizedBox(width: SizeConfig.getWidth(10)),

                Container(
                  alignment: Alignment.center,
                  height: SizeConfig.getHeight(25),
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                  decoration: BoxDecoration(color: categoryBg, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                  potData.challengeCategory?.content??'N/A',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color:categoryText),
                  ),
                ),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(30)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                statItem(AppImages.timeDurationIcon, 'Duration', '${potData.duration} days', context),
                statItem(AppImages.userIcon, 'Participants', potData.totalParticipants.toString(), context),
                statItem(AppImages.flagGoalIcon, 'Success Rate', '23%', context),
                statItem(AppImages.fireIcon, 'Avg Streak', '45 days', context),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
            Row(
              children: [
                SvgPicture.asset(AppImages.fileIcon),
                Text('Challenge Rules', style: Theme.of(context).textTheme.labelLarge),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(5)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.getHeight(5)),
                if (potData.rules != null && potData.rules!.isNotEmpty)
                  ...potData.rules!.map((rule) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: SizeConfig.getHeight(7)),
                      child: challengeRules(rule, context),
                    );
                  })
                else
                  Text(
                    'No rules available',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: AppColors.white),
                  ),
                SizedBox(height: SizeConfig.getHeight(15)),
              ],
            ),
            SizedBox(height: SizeConfig.getHeight(15)),

            GradientButton(
              onPressed: () {
                Get.toNamed(Routes.POT_PAYMENT_SCREEN,arguments: {'potData':potData,'categoryBg':categoryBg,'categoryText':categoryText,'gradient':gradient});
              },
              text: 'Join this Challenge',
              height: SizeConfig.getHeight(50),
            ),
            SizedBox(height: SizeConfig.getHeight(30)),
            Text('Milestone Badges', style: Theme.of(context).textTheme.labelLarge),
            SizedBox(height: SizeConfig.getHeight(10)),
            badgeItem('Day 7', 'Week Warrior Badge', context),
            badgeItem('Day 21', 'Habit Former Badge', context),
            badgeItem('Day 50', 'Unstoppable Badge', context),
            badgeItem('Day 75', 'Hard Champion Badge', context),
          ],
        ),
      ),
    );
  }

  Widget statItem(String iconPath, String title, String value, BuildContext context) {
    return Column(
      children: [
        Container(
          height: SizeConfig.getHeight(70),
          width: SizeConfig.getWidth(70),
          alignment: Alignment.center,
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFA726), Color(0xFFFF7043)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(8)),
            child: SvgPicture.asset(iconPath),
          ),
        ),
        SizedBox(height: SizeConfig.getHeight(6)),
        Text(title, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffB9C0C9))),
        Text(value, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.white)),
      ],
    );
  }

  Widget challengeRules(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "• ",
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
          ),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
            ),
          ),
        ],
      ),
    );
  }

  Widget badgeItem(String title, String subtitle, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.getHeight(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 8),
            height: SizeConfig.getHeight(50),
            width: SizeConfig.getWidth(50),
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withValues(alpha: 0.1)),
            child: SvgPicture.asset(AppImages.starBadgeIcon),
          ),
          SizedBox(width: SizeConfig.getWidth(10)),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$title\n',
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
                  ),
                  TextSpan(
                    text: subtitle,
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
