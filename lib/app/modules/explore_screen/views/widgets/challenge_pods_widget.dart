import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/explore_screen/controllers/explore_screen_controller.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/comman_tab_selector.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/custom_button.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class ChallengePodsWidget extends GetView<ExploreScreenController> {
  const ChallengePodsWidget({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      padding: 0,
      headerTitle: S.of(context).challengesPots,
      boldWords: [S.of(context).pots],
      rightButtonText: 'Create',
      onRightButtonTap: () {
        Get.toNamed(Routes.CREATE_POD_SCREEN);
      },
      child: Column(
        children: [
          Text(
            'Put your money where your goals are',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
            child: CustomTabSelector(
              selectedIndex: controller.challengePodSelectedIndex,
              tabs: controller.challengePodTabs,
              verticalPadding: SizeConfig.getHeight(8),
              horizontalPadding: SizeConfig.getWidth(16),
              showIcon: false,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Obx(() {
              switch (controller.challengePodSelectedIndex.value) {
                case 0:
                  return ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 2,
                    separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
                    itemBuilder: (context, index) {
                      final challenge = controller.activeChallenges[index];
                      final List<Color> colors = List<Color>.from(challenge['gradient']);
                      final Color categoryBg = challenge['categoryBg'];
                      final Color categoryText = challenge['categoryText'];
                      return Container(
                        height: SizeConfig.getHeight(440),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: colors,
                            stops: const [0.4, 0.8],
                          ),
                        ),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(16),
                                  ),
                                  child: Image.asset(
                                    challenge['image'],
                                    height: SizeConfig.getHeight(210),
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: SizeConfig.getHeight(12),
                                  right: SizeConfig.getWidth(15),
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: SizeConfig.getHeight(30),
                                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                                    decoration: BoxDecoration(
                                      color: categoryBg,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      challenge['category'],
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(color: categoryText),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    challenge['title'],
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  SvgPicture.asset(AppImages.shareIcon),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                              child: Text(
                                challenge['description'] ??
                                    'Complete 75 days of discipline with daily workouts, diet, reading, and cold showers',
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffBEBEBE)),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.potIcon,
                                        height: SizeConfig.getHeight(22),
                                        width: SizeConfig.getWidth(22),
                                      ),
                                      SizedBox(width: 5),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: '\$750\n',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                            ),
                                            TextSpan(text: 'Total Pot', style: Theme.of(context).textTheme.bodySmall),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.communityIcon,
                                        height: SizeConfig.getHeight(18),
                                        width: SizeConfig.getWidth(18),
                                      ),
                                      SizedBox(width: 5),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: '30\n',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                            ),
                                            TextSpan(
                                              text: 'Participants',
                                              style: Theme.of(context).textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomElevatedButton(
                                    onPressed: () {},
                                    text: 'View Detail',
                                    isOutlined: true,
                                    height: SizeConfig.getHeight(45),
                                    width: SizeConfig.getWidth(185),
                                    borderRadius: 8,
                                    borderColor: AppColors.primaryMid,
                                    textStyle: Theme.of(
                                      context,
                                    ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  GradientButton(
                                    height: SizeConfig.getHeight(45),
                                    width: SizeConfig.getWidth(185),
                                    text: 'Check-in Today',
                                    onPressed: () {},
                                    borderRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );

                case 1:
                  return ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 2,
                    separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
                    itemBuilder: (context, index) {
                      final challenge = controller.completedChallenges[index];
                      final List<Color> colors = List<Color>.from(challenge['gradient']);
                      final Color categoryBg = challenge['categoryBg'];
                      final Color categoryText = challenge['categoryText'];
                      return Container(
                        height: SizeConfig.getHeight(460),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: colors,
                            stops: const [0.4, 0.8],
                          ),
                        ),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(16),
                                  ),
                                  child: Image.asset(
                                    challenge['image'],
                                    height: SizeConfig.getHeight(210),
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: SizeConfig.getHeight(12),
                                  right: SizeConfig.getWidth(15),
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: SizeConfig.getHeight(30),
                                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                                    decoration: BoxDecoration(
                                      color: AppColors.completed,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      challenge['category'],
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.white),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: SizeConfig.getHeight(12),
                                  left: SizeConfig.getWidth(15),
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: SizeConfig.getHeight(30),
                                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                                    decoration: BoxDecoration(
                                      color: categoryBg,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      challenge['category'],
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(color: categoryText),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    challenge['title'],
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  SvgPicture.asset(AppImages.shareIcon),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                              child: Text(
                                challenge['description'] ??
                                    'Complete 75 days of discipline with daily workouts, diet, reading, and cold showers',
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffBEBEBE)),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.potIcon,
                                        height: SizeConfig.getHeight(22),
                                        width: SizeConfig.getWidth(22),
                                      ),
                                      SizedBox(width: 5),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: '\$750\n',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                            ),
                                            TextSpan(text: 'Total Pot', style: Theme.of(context).textTheme.bodySmall),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.communityIcon,
                                        height: SizeConfig.getHeight(18),
                                        width: SizeConfig.getWidth(18),
                                      ),
                                      SizedBox(width: 5),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: '8/20\n',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                            ),
                                            TextSpan(text: 'Winners', style: Theme.of(context).textTheme.bodySmall),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: SizeConfig.getWidth(16),
                                vertical: SizeConfig.getHeight(5),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(16)),

                              height: SizeConfig.getHeight(80),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset(AppImages.calenderIcon),
                                      SizedBox(width: SizeConfig.getWidth(8)),
                                      Text('You Won!', style: Theme.of(context).textTheme.bodySmall),
                                    ],
                                  ),

                                  Text('+\$50', style: Theme.of(context).textTheme.bodySmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );

                default:
                  return const SizedBox.shrink();
              }
            }),
          ),
          SizedBox(height: SizeConfig.getHeight(20)),
        ],
      ),
    );
  }
}
