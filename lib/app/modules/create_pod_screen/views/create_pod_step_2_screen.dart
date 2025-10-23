import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/custom_elevated_button.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/widgets/challenge_setting_container_widget.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/widgets/payout_structure_widget.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/widgets/pod_amount_container_widget.dart';

import '../controllers/create_pod_screen_controller.dart';

class CreatePodStepTwoScreenView extends GetView<CreatePodScreenController> {
  const CreatePodStepTwoScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      headerTitle: S.of(context).createChallengePot,
      boldWords: [S.of(context).create],
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(30)),
        child: Form(
          key: controller.stepTwoFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(50)),
                child: Text(
                  S.of(context).step2Of3,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(20)),
              ChallengeSettingContainerWidget(),

              SizedBox(height: SizeConfig.getHeight(15)),
              Text(S.of(context).payoutStructure, style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: SizeConfig.getHeight(12)),
              Obx(
                () => Column(
                  children: [
                    PayoutStructureWidget(
                      value: 'equal',
                      groupValue: controller.selectedPayoutStructure.value,
                      headingText: S.of(context).equalSplit,
                      text: S.of(context).allWinnersReceiveEqualShareOfThePot,
                      icon: AppImages.communityIcon,
                      onChanged: (val) => controller.changeValue(val),
                    ),
                    SizedBox(height: SizeConfig.getHeight(12)),
                    PayoutStructureWidget(
                      value: 'performance',
                      groupValue: controller.selectedPayoutStructure.value,
                      headingText: S.of(context).performanceBased,
                      text: S.of(context).payoutsBasedOnStreakStrengthAndCompletionQuality,
                      icon: AppImages.arrowGrowthIcon,
                      onChanged: (val) => controller.changeValue(val),
                    ),
                  ],
                ),
              ),
              Obx(() {
                if (controller.selectedPayoutStructure.value == 'equal') {
                  return PodAmountContainerWidget(
                    buyAmount: '\$${controller.buyAmountController.text}\n',
                    splitValue: '\$${controller.calculatePerWinner().toStringAsFixed(2)}\n',
                  );

                } else {
                  return SizedBox.shrink();
                }
              }),
              SizedBox(height: SizeConfig.getHeight(25)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomElevatedButton(
                    height: 40,
                    width: 120,
                    text: 'Back',
                    onPressed: () {
                      Get.back();
                    },
                    borderRadius: 8,
                    isOutlined: true,
                    borderColor: AppColors.primaryMid,
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  GradientButton(
                    height: 40,
                    width: 180,
                    text: S.of(context).nextRulesReview,
                    onPressed: () {
                      controller.setStepTwoParams();
                    },
                    borderRadius: 8,
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.getHeight(25)),
            ],
          ),
        ),
      ),
    );
  }
}
