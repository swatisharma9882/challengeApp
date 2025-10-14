import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/bottom_widget.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/community_post_widget.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/subscription_widget.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/today_progress_widget.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/top_streakers_card.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1B1B1D),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: SizeConfig.getHeight(25)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(AppImages.logo, width: SizeConfig.getWidth(85), height: SizeConfig.getHeight(62)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: S.of(context).goodMorningn,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w400),
                      children: [
                        TextSpan(
                          text: 'Alex',
                          style: Theme.of(
                            context,
                          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600, color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: SizeConfig.getHeight(10),
                      horizontal: SizeConfig.getWidth(5),
                    ),
                    child: SvgPicture.asset(AppImages.morningIcon),
                  ),
                  Spacer(),
                  SvgPicture.asset(AppImages.notificationIcon),
                  SizedBox(width: SizeConfig.getWidth(20)),
                  SvgPicture.asset(
                    AppImages.streakIcon,
                    height: SizeConfig.getHeight(24),
                    width: SizeConfig.getWidth(24),
                  ),
                  SizedBox(width: SizeConfig.getWidth(5)),
                  RichText(
                    text: TextSpan(
                      text: '05\n',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w300),
                      children: [
                        TextSpan(
                          text: S.of(context).day,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: Text(
                S.of(context).readyToCrushYourGoalsToday,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(10)),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: TodayProgressWidget(),
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: TopStreakersCard(),
            ),
            SizedBox(height: SizeConfig.getHeight(25)),
            Image.asset(AppImages.bottomImage),
            SizedBox(height: SizeConfig.getHeight(25)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(18)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppImages.peopleCommunityIcon,
                    height: SizeConfig.getHeight(21),
                    width: SizeConfig.getWidth(21),
                  ),
                  SizedBox(width: SizeConfig.getWidth(10)),
                  Text(
                    S.of(context).communityUpdates,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: SizeConfig.getWidth(125)),
                  Text(S.of(context).viewAll, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(15)),
            CommunityPostWidget(),
            SizedBox(height: SizeConfig.getHeight(15)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(18)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppImages.solarStarIcon,
                    height: SizeConfig.getHeight(25),
                    width: SizeConfig.getWidth(25),
                  ),
                  SizedBox(width: SizeConfig.getWidth(10)),
                  Text(
                    S.of(context).unlockMoreWithSwornPlus,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(20)),
            PlanCard(
              title: S.of(context).basic,
              subtitle: S.of(context).free,
              sectionTitle:S.of(context).challengePots,
              features: [
                S.of(context).joinUpTo5GroupsPublicOrPrivate,
                S.of(context).joinUpTo5Challenges,
                S.of(context).communityFeedAccessPostLikeCommentCheerOthers,
                S.of(context).basicStreakTracking30dayHistorySimpleReminders,
                S.of(context).GracePeriodStreakSaver,
              ],
            ),
            PlanCard(
              title: S.of(context).swornPlusnpremiumPower,
              subtitle: "\$6.99",
              sectionTitle: S.of(context).accountabilityUpgrades,
              isRecommended: true,
              features: [
                S.of(context).unlimitedGoalsNoCap,
                S.of(context).unlimitedGroupsCreateJoinAsManyAsYouWant,
                S.of(context).unlimitedChallengesJoinOrCreateWithoutRestriction,
                S.of(context).verificationBadge,
                S.of(context).premiuminviteonlyGroups,
              ],
              titleGradient: AppColors.textGradient,
              badgeGradient: AppColors.buttonGradient,
              textGradient: AppColors.textGradient,
            ),
            SizedBox(height: SizeConfig.getHeight(30)),
            BottomWidget(),
          ],
        ),
      ),
    );
  }
}
