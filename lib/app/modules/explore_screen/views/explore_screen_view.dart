import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/challenges/challenges_widgets.dart';
import 'package:sworn_app/app/modules/explore_screen/views/widgets/leader_board/leader_boards_widget.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/community_post_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/comman_tab_selector.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/explore_screen_controller.dart';

class ExploreScreenView extends GetView<ExploreScreenController> {
  const ExploreScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CommonLayout(
          headerTitle: S.of(context).explore,
          boldWords: [S.of(context).explore],
          showBackButton: true,
          onBack: () {
            Get.offAllNamed(
              Routes.BOTTOM_NAV_BAR_SCREEN,
              arguments: {'selectedIndex': 0},
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(10)),
            child: Column(
              children: [
                SizedBox(height: SizeConfig.getHeight(20)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                  height: SizeConfig.getHeight(81),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: AppColors.yellowLight),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            S.of(context).challengePots,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.textBlack),
                          ),
                          Text(
                            S.of(context).putMoneyOnYourGoalsAndWinBig,
                            style: Theme.of(
                              context,
                            ).textTheme.labelSmall?.copyWith(color: AppColors.textBlack, fontSize: 10),
                          ),
                        ],
                      ),
                      CustomElevatedButton(
                        height: SizeConfig.getHeight(35),
                        text: S.of(context).explorePots,
                        textStyle: Theme.of(context).textTheme.bodySmall,
                        onPressed: () {
                          Get.toNamed(Routes.CHALLENGE_POT_SCREEN);
                        },
                        color: AppColors.blackLight,
                        borderRadius: 30,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: SizeConfig.getHeight(20)),
                CustomTabSelector(
                  selectedIndex: controller.selectedIndex,
                  tabs: controller.tabs,
                  verticalPadding: SizeConfig.getHeight(8),
                  horizontalPadding: SizeConfig.getWidth(16),
                  showIcon: false,
                  onTabSelected: (index) => controller.onTabChanged(index),
                ),


                SizedBox(height: SizeConfig.getHeight(20)),
                Obx(() {
                  if (controller.selectedIndex.value != 1) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.selectedIndex.value == 0
                              ? S.of(context).communityChallenges
                              : S.of(context).categoryLeaderboards,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        if (controller.selectedIndex.value == 0) SvgPicture.asset(AppImages.filterIcon),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                }),

                SizedBox(height: SizeConfig.getHeight(20)),

                Obx(() {
                  switch (controller.selectedIndex.value) {
                    case 0:
                      return ChallengesWidgets();

                    case 1:
                      return CommunityPostWidget();

                    case 2:
                      return LeaderBoardsWidget();

                    default:
                      return const SizedBox.shrink();
                  }
                }),
                SizedBox(height: SizeConfig.getHeight(20)),
              ],
            ),
          ),
        ),
        Obx(
          () => controller.challengeListController.isLoading.value
              ? Container(
                  color: Colors.black38,
                  child: Center(child: CustomLoader()),
                )
              : SizedBox.shrink(),
        ),
      ],
    );
  }
}
