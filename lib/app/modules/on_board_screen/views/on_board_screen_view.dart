import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/gradient_text.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/custom_button.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/custom_rich_text.dart';
import 'package:video_player/video_player.dart';

import '../controllers/on_board_screen_controller.dart';

class OnBoardScreenView extends GetView<OnBoardScreenController> {
  const OnBoardScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          Obx(() {
            if (!controller.isInitialized.value || !controller.videoController.value.isInitialized) {
              return Shimmer(
                duration: const Duration(seconds: 3),
                interval: const Duration(seconds: 5),
                color: AppColors.white,
                colorOpacity: 0.2,
                enabled: true,
                direction: const ShimmerDirection.fromLTRB(),
                child: Container(color: AppColors.grey),
              );
            }

            return Positioned.fill(
              child: FittedBox(
                fit: BoxFit.contain,
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: controller.videoController.value.size.width,
                  height: controller.videoController.value.size.height,
                  child: VideoPlayer(controller.videoController),
                ),
              ),
            );
          }),

          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(top: SizeConfig.getHeight(40), left: SizeConfig.getWidth(10)),
              child: Image.asset(AppImages.logo, width: SizeConfig.getWidth(96), height: SizeConfig.getHeight(74)),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.only(top: SizeConfig.getHeight(40), right: SizeConfig.getWidth(25)),
              child: CustomButton(
                onPressed: () {
                  controller.videoController.pause();
                  Get.toNamed('/sign-in-screen');
                },
                text: S.of(context).skip,
              ),
            ),
          ),

          Positioned.fill(
            child: IgnorePointer(
              child: Container(decoration: BoxDecoration(gradient: AppColors.onBoardingBlackGradient)),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: SizeConfig.getHeight(100)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    S.of(context).dontJustStart,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: SizeConfig.getTextSize(22),
                      fontWeight: FontWeight.w300,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  GradientText(
                    S.of(context).swornHelpsYouFinish,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: SizeConfig.getTextSize(22),
                      fontWeight: FontWeight.w600,
                    ),
                    gradient: AppColors.textGradient,
                  ),
                  SizedBox(height: SizeConfig.getHeight(25)),

                  GradientButton(
                    onPressed: () {
                      controller.videoController.pause();
                      Get.toNamed('/sign-up-screen');
                    },
                    text: S.of(context).createAnAccount,
                  ),
                  SizedBox(height: SizeConfig.getHeight(50)),
                  CustomRichText(
                    normalText: S.of(context).alreadyHaveAnAccount,
                    actionText: S.of(context).signIn,
                    onTap: () {
                      controller.videoController.pause();
                      Get.toNamed('/sign-in-screen');
                    },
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
