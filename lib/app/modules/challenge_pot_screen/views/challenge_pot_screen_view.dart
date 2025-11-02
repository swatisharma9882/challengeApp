import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sworn_app/app/modules/bottom_nav_bar_screen/controllers/bottom_nav_bar_screen_controller.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/views/widgets/active_challenge_pot_widget.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/views/widgets/available_challenge_pot_widget.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/views/widgets/completed_challenge_pot_widget.dart';
import 'package:sworn_app/app/routes/app_pages.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/core/utils/route_manager.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/comman_tab_selector.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/challenge_pot_screen_controller.dart';

class ChallengePotScreenView extends GetView<ChallengePotScreenController> {
  const ChallengePotScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CommonLayout(
          padding: 0,
          headerTitle: S.of(context).challengesPots,
          boldWords: [S.of(context).pots],
          rightButtonText: 'Create',
          onRightButtonTap: () {
            Get.toNamed(Routes.CREATE_POT_SCREEN)?.then((result) {
              if (result == true) {
                AppLogger.instance.e('result');
              }
            });

            // controller.createFirstStepClearFields();
            RouteManager.navigateToNamed(Routes.CREATE_POT_SCREEN);
          },
          onBack: () {
            Get.offAllNamed(
              Routes.BOTTOM_NAV_BAR_SCREEN,
              arguments: {'selectedIndex': 2},
            );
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
                  onTabSelected: (index) => controller.onTabChanged(index),
                ),

              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Obx(() {
                  switch (controller.challengePodSelectedIndex.value) {
                    case 0:
                      return ActiveChallengePotWidget();
                    case 1:
                      return AvailableChallengePotWidget();
                    case 2:
                      return CompletedChallengePotWidget();

                    default:
                      return const SizedBox.shrink();
                  }
                }),
              ),
              SizedBox(height: SizeConfig.getHeight(20)),
            ],
          ),
        ),

        Obx(() {
          return controller.isLoading
              ? Container(
            color: Colors.black38,
            child: const Center(child: CustomLoader()),
          )
              : const SizedBox.shrink();
        }),

      ],
    );
  }
}
